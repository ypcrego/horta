import {
  ArrowLeft,
  Send,
  Image,
  Paperclip,
  Heart,
  MessageCircle,
  User,
} from "lucide-react";
import { useState, useRef, useEffect } from "react";
import { motion } from "motion/react";

interface Message {
  id: string;
  author: string;
  content: string;
  timestamp: string;
  likes: number;
  replies: number;
  isLiked?: boolean;
}

interface ForumProps {
  onNavigateBack: () => void;
  isEmbedded?: boolean;
}

export function Forum({
  onNavigateBack,
  isEmbedded = false,
}: ForumProps) {
  const [messages, setMessages] = useState<Message[]>(
    [
      {
        id: "1",
        author: "Maria Santos",
        content:
          "Pessoal, alguém tem dicas para controlar pulgões naturalmente? Estou tendo problemas no canteiro de alfaces.",
        timestamp: "Há 2 horas",
        likes: 5,
        replies: 3,
        isLiked: false,
      },
      {
        id: "2",
        author: "Carlos Mendes",
        content:
          "Ótima colheita de tomates hoje! Conseguimos 8kg. Obrigado a todos que ajudaram no cuidado! 🍅",
        timestamp: "Há 4 horas",
        likes: 12,
        replies: 7,
        isLiked: true,
      },
      {
        id: "3",
        author: "Ana Lima",
        content:
          "Lembrete: Amanhã tem oficina de compostagem às 14h. Não percam!",
        timestamp: "Há 6 horas",
        likes: 8,
        replies: 2,
        isLiked: false,
      },
      {
        id: "4",
        author: "Pedro Costa",
        content:
          "Alguém sabe quando é a próxima entrega de adubo orgânico? Preciso programar a adubação.",
        timestamp: "Ontem",
        likes: 3,
        replies: 5,
        isLiked: false,
      },
      {
        id: "5",
        author: "João Silva",
        content:
          "Terminei de instalar o novo sistema de irrigação no canteiro 3. Agora está automatizado!",
        timestamp: "Ontem",
        likes: 15,
        replies: 4,
        isLiked: true,
      },
    ].reverse(),
  );

  const [newMessage, setNewMessage] = useState("");
  const messagesEndRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({
      behavior: "smooth",
    });
  }, [messages]);

  const handleSendMessage = () => {
    if (newMessage.trim()) {
      const message: Message = {
        id: Date.now().toString(),
        author: "João Silva",
        content: newMessage,
        timestamp: "Agora",
        likes: 0,
        replies: 0,
        isLiked: false,
      };
      setMessages([...messages, message]);
      setNewMessage("");
    }
  };

  const handleLike = (id: string) => {
    setMessages(
      messages.map((msg) => {
        if (msg.id === id) {
          return {
            ...msg,
            isLiked: !msg.isLiked,
            likes: msg.isLiked ? msg.likes - 1 : msg.likes + 1,
          };
        }
        return msg;
      }),
    );
  };

  const getInitials = (name: string) => {
    return name
      .split(" ")
      .map((n) => n[0])
      .join("")
      .substring(0, 2)
      .toUpperCase();
  };

  const getAvatarColor = (name: string) => {
    const colors = [
      "bg-blue-500",
      "bg-green-500",
      "bg-amber-500",
      "bg-purple-500",
      "bg-pink-500",
      "bg-indigo-500",
    ];
    const index = name.charCodeAt(0) % colors.length;
    return colors[index];
  };

  return (
    <div
      className={
        isEmbedded
          ? "flex flex-col h-full bg-background"
          : "min-h-screen bg-background flex flex-col"
      }
    >
      {/* Header */}
      {!isEmbedded && (
        <header className="bg-card border-b border-border px-4 py-4 shadow-sm flex-shrink-0">
          <div className="max-w-4xl mx-auto">
            <div className="flex items-center gap-3">
              <button
                onClick={onNavigateBack}
                className="p-2 hover:bg-accent rounded-lg transition-colors"
              >
                <ArrowLeft className="w-5 h-5 text-foreground" />
              </button>
              <div className="flex-1">
                <h1 className="text-xl font-medium text-foreground">
                  Fórum da Comunidade
                </h1>
                <p className="text-sm text-muted-foreground">
                  35 membros ativos
                </p>
              </div>
            </div>
          </div>
        </header>
      )}

      {/* Messages */}
      <main className="flex-1 overflow-y-auto max-w-4xl mx-auto w-full p-4 pb-4">
        <div className="space-y-4">
          {messages.map((message) => (
            <motion.div
              key={message.id}
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="bg-card border border-border rounded-lg p-4 shadow-sm hover:shadow-md transition-shadow"
            >
              <div className="flex gap-3">
                {/* Avatar */}
                <div
                  className={`w-10 h-10 rounded-full ${getAvatarColor(message.author)} flex items-center justify-center text-white font-medium flex-shrink-0`}
                >
                  {getInitials(message.author)}
                </div>

                <div className="flex-1 min-w-0">
                  {/* Header */}
                  <div className="flex items-center gap-2 mb-2">
                    <span className="font-medium text-card-foreground">
                      {message.author}
                    </span>
                    <span className="text-xs text-muted-foreground">
                      •
                    </span>
                    <span className="text-xs text-muted-foreground">
                      {message.timestamp}
                    </span>
                  </div>

                  {/* Content */}
                  <p className="text-card-foreground mb-3">
                    {message.content}
                  </p>

                  {/* Actions */}
                  <div className="flex items-center gap-4">
                    <button
                      onClick={() => handleLike(message.id)}
                      className={`flex items-center gap-1.5 text-sm transition-colors ${
                        message.isLiked
                          ? "text-red-600"
                          : "text-muted-foreground hover:text-red-600"
                      }`}
                    >
                      <Heart
                        className={`w-4 h-4 ${message.isLiked ? "fill-current" : ""}`}
                      />
                      <span>{message.likes}</span>
                    </button>
                    <button className="flex items-center gap-1.5 text-sm text-muted-foreground hover:text-primary transition-colors">
                      <MessageCircle className="w-4 h-4" />
                      <span>{message.replies}</span>
                    </button>
                  </div>
                </div>
              </div>
            </motion.div>
          ))}
          <div ref={messagesEndRef} />
        </div>
      </main>

      {/* Input */}
      <footer className="bg-card border-t border-border p-3 sm:p-4 flex-shrink-0">
        <div className="max-w-4xl mx-auto">
          <div className="flex gap-2">
            <div className="flex-1 relative">
              <input
                type="text"
                value={newMessage}
                onChange={(e) => setNewMessage(e.target.value)}
                onKeyPress={(e) =>
                  e.key === "Enter" && handleSendMessage()
                }
                placeholder="Escreva uma mensagem..."
                className="w-full px-4 py-3 pr-20 bg-background text-foreground border border-border rounded-lg focus:outline-none focus:ring-2 focus:ring-primary"
              />
              <div className="absolute right-2 top-1/2 -translate-y-1/2 flex gap-1">
                <button className="p-2 hover:bg-accent rounded-lg transition-colors text-muted-foreground">
                  <Image className="w-4 h-4" />
                </button>
                <button className="p-2 hover:bg-accent rounded-lg transition-colors text-muted-foreground">
                  <Paperclip className="w-4 h-4" />
                </button>
              </div>
            </div>
            <button
              onClick={handleSendMessage}
              disabled={!newMessage.trim()}
              className="px-6 bg-primary text-primary-foreground rounded-lg hover:opacity-90 transition-opacity disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center"
            >
              <Send className="w-5 h-5" />
            </button>
          </div>
        </div>
      </footer>
    </div>
  );
}