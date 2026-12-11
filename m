Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990122;
	b=0OxwdbFFv/7Ya8cIb8Mqc9gteyMJncv/RAVhgcqzcRyAdbyIJqOLAsIb+W9tOZiiuEqp
	 5Aqjpq34n4Iaq4N+d6NviMV3wMMk8NjQ1nrhN+YxL0s6cZqmat5DHjLDajjv36C0WXm1L
	 dSG8Ii98CvySuujsvQqqfD1+1U/L2iSmHmzcsSaw2ErTdqHPNlObhvAIL0vYqETPat/35
	 uFM6GSBDIbwAwJEFV0qlGTUV4FrJ0FxY0m4ir/bQ9vyZ+UnZIiUWLDcgR/0MY9Yw0x6rd
	 CJvjuQBgRmd9NBnZhdH4hTeHmuhfvFP6TbAIFp72J0dmUs81/4dB/oPfUNQvsMQxToA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
	b=dBIhyG9HztQJygIrmK7krfmHixFPzF8ileD7Wan7hxF2BHZBuuMvJ4iv15+ajDTpNF8X
	 5ACDEgNBT46uqK5dUBqY6zbLGdeMdDOQqRlEpVgh7x81Q3kOwrAauiUmDJPPUxnVA/IUb
	 xSpPF7wsCdInxSVn3sU3xkxHKJhxab59u+TZ1hvRj8cbM0zcsOWs82ORaaQbCcVP8X2U+
	 8wuh+Kel1loauJpJ7MML+53XRq4ih5falmbxBFbknDg07gaWrsl/hBRpyesGaQdbBy2Sl
	 5vqzWwYPo6glse3swNaZcsboFKiuG+7TGsF+SkZFWS1DUA9b1siKIsbJmprTTm6pvQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qra63E0I;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8F5606A325
	for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 11:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8F5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qra63E0I
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so420109f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 03:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796990121; x=1797594921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
        b=Qra63E0IoVR+zvVFXPvHqgcSj/FJEpogmJ/SgBxL+d21ZkKnu6p8Ve8ZXZXgyTN9kK
         rs8PBq+ySXT6JH0BbpfXt7oSJyOqqnQ0q5SNMScofGa1eMJj33zH4WO7aF9Jp01+QymD
         1Gjx6sCuf9bhdUqbZ++D4DQIqYWzgU0oDWgK6xVE+xgND1LNUl5bIP3N8cpVa6mkMTeX
         B6AJQC+yFgm2Dh2eUjLDGT82SjR4nN7w4Jf/NQD+VsoZuL0oBIjJ6iQxvcnKlnwr/ooi
         k57VC5yzv/u+hAWlRr6LQR48KKZL7LEjqNsMLhSwwgJ12iK8yYNh/kSYfDGAUi4zCa0s
         I8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990121; x=1797594921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
        b=Mw4XBdYUO3+VLlf67sOOb+/r1UqqzcBWMeXgWbhQ6ONptBXOOB762Yo3GEOXBARgJD
         D4aiMgwepJhT2R9IOQkzTu1ZdrkUbE69TyqePt+KQpjdQTkx/03B08yQ364EMLOrpHWK
         SjvKNM16WnKswho/Asfft4ut7GePNU6MVqnodM5oamusNiVoY/4WPXkowaLkRDEvW2HT
         dR6Qxk8u12KCSoZaEstDfi1+ADfx1C5f4pfzg3eXkPX5ciYcqjItzD+94dxoAE7OxuAl
         mIBQ8SJxJ2431JjNF7LhggYe9cgGcr4QxIJUJdXr7jc3nv04gkMJ31p4nM5Giq0lfm5H
         504A==
X-Forwarded-Encrypted: i=1; AL+hErHJ2G/G0Yhu2MAR7SfKYiwuVCWQEeGCyoNbOGSoIOBy3Yn3DKdOp1VdsYF/BT5lvaj5YrXfykwqYXiuY1v25qwMMA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+oiEL9E5BtIXMa6E6yxeRvhpZGzo83RpElstcECE0QO9/2Edea
	1fV/0PbVfEri5L9RcF7/iy1QjiOb8KbWkfsE8n7xdPBItaQT8ZkJAtvLQB48ImrP8q8=
X-Gm-Gg: AZFdTZc38RbZf//EPa6s8pqPnHRJjxAaFmyHZg5ancqGJIwV4fi4uxv7c/BBKg/Flju
	tjrRy2JUmvomQVCdnaM6qq8BOaRwHUBdDxK/lGDedrgcgF6iIWZ01PcAVcoNhMrEl/dqSXtPkHJ
	j0lzZAzVjBwvv30EVSOt5zH+Enm9OyWjaExdusAyIxfQWG0wYo2Pg1E9Ghyhvx/7uy5pza01sxk
	JHxdGPnoyVkLgbS9i81IyAFTjggv4Ga2LjTmJ7tG9H79U4vlrSbdZ9Kn+St5ZEXAX98NdcZN0EI
	VnX+5qAX7S56pJdlDnRnfScfMxgh9qzPpmDgbjPpy9hwphjJPNqV8O6uD9XmCsNhGPA0QnFSchx
	w6TUTd7lm+QwpLaZF2ntI4W89x0sYsfOZOgM2sJPc4JsUSib1AF2TnIDGLR1X532T1Z+d4T3StY
	VWpj1vw1oAk2j09o6zjDM3qUZ2gP93b4g5Son4XIgwYhugFpQwN8rszB9gowlx8hhiW1AREUsjw
	QU+yElsRvYFNQb7gRt9skQu5eoAMQcKMc7CPLnO932nXxHg4trL9A6bGHTOrsDPxgzlhdWnjeo2
	X/PMRH9zrW+H1K03VZFjTyF/wITEHwxKrhe6EhuoMvhfZwS5eI9BGAVDEJIO
X-Received: by 2002:a05:600c:6215:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bc27b6b4a6mr48968155e9.12.1796990120817;
        Fri, 11 Dec 2026 03:55:20 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm44366225e9.0.2026.12.11.03.55.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:55:20 -0800 (PST)
Message-ID: <c1f4e96d-8fdb-4458-b692-4f035fe2f88b@linaro.org>
Date: Fri, 11 Dec 2026 13:55:19 +0200
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox
 Array
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>, Conor Dooley
 <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-samsung-soc@vger.kernel.org
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 4:56 AM, Douglas Anderson wrote:
> +            mailbox@0 {
> +                reg = <0x0000 0x1000>;
> +                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,tx-queue-payload-words = <4>;
> +            };

Another optional nit, R-b tag stays:
dts-coding-style.rst only asks for blank lines before status and
child nodes; the ones between properties in the example could go.

