
import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import OpenAI from 'openai';

const app = express();

app.use(cors());
app.use(express.json({ limit: '100kb' }));

const client = new OpenAI({
  apiKey: process.env.OPENAI_API_KEY,
});

const prompts = {
  summarize: 'Summarize the note clearly and briefly.',
  improve: 'Improve the writing while keeping the original meaning.',
  tasks: 'Extract actionable tasks from the note as a clear bullet list.',
  title: 'Suggest one short, suitable title for this note.',
};

app.get('/', (req, res) => {
  res.json({ message: 'QuickNote API is running.' });
});

app.post('/ai/note', async (req, res) => {
  try {
    const { note, action } = req.body;

    if (typeof note !== 'string' || !note.trim()) {
      return res.status(400).json({ error: 'A note is required.' });
    }

    if (note.length > 12000) {
      return res.status(400).json({ error: 'Note is too long.' });
    }

    if (!prompts[action]) {
      return res.status(400).json({ error: 'Invalid AI action.' });
    }

    if (!process.env.OPENAI_API_KEY) {
      return res.status(500).json({ error: 'AI service is not configured.' });
    }

    const response = await client.responses.create({
      model: process.env.OPENAI_MODEL || 'gpt-4.1-mini',
      instructions: prompts[action],
      input: note,
    });

    res.json({
      result: response.output_text || 'No result returned.',
    });
  } catch (error) {
    console.error('AI request failed:', error.message);
    res.status(500).json({ error: 'AI request failed.' });
  }
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`QuickNote API running on port ${PORT}`);
});
  
