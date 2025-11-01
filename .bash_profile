export CLAUDE_API_KEY=Sk-kkAI-74ca9454a312dcd0ccde55f3b1945ece7d6138d796a02968ce82ecbea4a2ebe5kk_7coguugokmohw52p-kk1f1ae1ff
export GROQ_API_KEY=Sk-kkAI-74ca9454a312dcd0ccde55f3b1945ece7d6138d796a02968ce82ecbea4a2ebe5kk_7coguugokmohw52p-kk1f1ae1ff
export ALLOWED_MODELS=moonshotai/kimi-k2:free,qwen/qwen3-32b:free,meta-llama/llama-4-maverick:free,deepseek/deepseek-chat,deepseek/deepseek-reasoner,google/gemini-2.5-flash-image-preview,openai/gpt-5-nano,openai/gpt-5-mini,google/gemini-2.5-flash,moonshot/kimi-k2-0711-preview,deepseek/deepseek-chat-v3-0324:free,openai/gpt-4.1-mini,deepseek/deepseek-r1-0528:free,google/gemini-2.0-flash-exp:free,alibaba/qwen3-coder-plus,x-ai/grok-code-fast-1,moonshotai/kimi-k2-0905
export OPENAI_API_BASE=https://kodekey.ai.kodekloud.com/v1
export AZURE_OPENAI_ENDPOINT=https://kodekey.ai.kodekloud.com/openai
export OPENAI_API_KEY=Sk-kkAI-74ca9454a312dcd0ccde55f3b1945ece7d6138d796a02968ce82ecbea4a2ebe5kk_7coguugokmohw52p-kk1f1ae1ff
export GROQ_API_BASE=https://kodekey.ai.kodekloud.com
export AZURE_OPENAI_API_KEY=Sk-kkAI-74ca9454a312dcd0ccde55f3b1945ece7d6138d796a02968ce82ecbea4a2ebe5kk_7coguugokmohw52p-kk1f1ae1ff
export CLAUDE_API_BASE=https://kodekey.ai.kodekloud.com
termwidth="$(tput cols)"

# Adjust the spacing for the "Welcome to ..." and "All rights ..." lines.

left_align() {
  local padding="$(printf '%0.1s' \ {1..500})"
  local padding_percentage="$1"
  local padding_width=$((termwidth*padding_percentage/100))
  printf '%*.*s %s %*.*s\n' "$padding_width" "$padding_width" "$padding" "$2" 0 "$((termwidth-1-${#2}-padding_width))" "$padding"
}

left_align 6 "Welcome to the KodeKloud Hands-On lab"
figlet -w ${termwidth} -f slant KODEKLOUD | lolcat
left_align 10 "All rights reserved"
source /root/.bashrc 2>/dev/null
