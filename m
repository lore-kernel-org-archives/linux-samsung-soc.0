Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276256;
	b=AktYyppBpANuG16ra9xR9jReWRBYLlX2MfvLHDUKsTifVj8NNQayL1bWFS+1zDvkz+JU
	 1l031i5NNzghQEwYQvt7kvTGRjVhDH3O9PPu7t+mDpF97Aef/q7hK63LKc4CSJsrzTwIz
	 upzv+FoQ0HapFEogIQNtWxzJMhJIMUCXxjs49RhHlZCTlRIPvrokDmfEwqOeRchuxUrZA
	 Y3bVaj8cfLSTZ1nL04YGvJO8Hj1w+EeHhWW6zMP4zAgiujW23BFAIybjMdS2pDMw7h9/T
	 sthaz2IfarIn7iOz/6FRbj58fsE10wkOz3Bk8IRxD/Taiaipdw9cHGa0vusyKNOcdfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
	b=OxAnFL/BdQ0jRZN2jjdVFYSFQ9d5lLOzY5OJVo7UKHnDyxO4jcVTERC/0CmL0Z+EPZO2
	 mnr3hj6SuAxryGXddVUHBkY72ogKEHpWZf8U95VssMQ10BTXydMBl5Amp6G67YyvTL2sP
	 Kc3WU1O8cBi5B5LWRf+Jx6HafC2Qu3tW+ONWpkEt2beUPH4q/Zo021aCA+XdJCJlYd7nV
	 6Q9qpMuYcAH2ojGNkUf/9kbZc5lH1Dg/pMhIeZ+teWbf3K+brjoR4RDdlqpywXxAcfbhY
	 rZrP3L+SYdLHs8gyjkOW9ozpIr2endWbRk3TijRJBkV0+bSyHjXOA/dAenV885wkXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jq1tqnBH;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31CC606A326
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 19:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31CC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jq1tqnBH
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c554563b826so73147066b.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 11:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276254; x=1797881054; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
        b=Jq1tqnBHOoGEHiB3IC9fSM70p7S938CVoun2731/Eu3aggU8ZngBkQzXsSGUl26aJs
         WWHj7dCYP8altMm2+d4rzZDJFN9c79Rrs5hWnSAnZ5Cg9na9yoICszctvNHgpxmeTBJ8
         8zZhqVxvUEm5nlPzO2qm5LVjE3ToLYqVAALvU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276254; x=1797881054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
        b=uy3yTaMMDdM5T523KWboCgnzETcR5Ac9zrNZ3/A4eY8dF4fyKuWwwEEMjyubYPVeW/
         XOwsUTXpHftYxqGlrRQhN6KZ7aG+Yb4wKtXBtdcj9Vsa1CEj4YDid6z+1TLYRGyr1w4D
         ZvztNGQ3k1ccTsbwlhL1dEE4jsXIwa3ZLDXAcIEDhJZkUktb9U17PxXIx5mia/TnNCid
         Yum8qV+ql8RpWRoVWLnnFnr49m85OgRCa7n+WrlLiHchZMVHsohH2h6ixKQ+VeJ5K1Fd
         mIv2Hfd+oqbsFpyg7xysC9OPC6AecNT8mMjiOxRrzVXkK9pxnRXmygNjfqQH32NHMgTX
         B9nw==
X-Forwarded-Encrypted: i=1; AL+hErHwO4ARQV1pss1DkA318V9FjeXO6MNJ3DPvFeENrWLUf3Wc0m2ZGdIIsGM4228zFW9xTUxZI7B94MjmgIi8qT7idQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/hm/Bv+4BKKPhrwx/VyxnU335wgq1diqYZDJgpYJ5wVywlIvNb
	gzBrMwJXh5WvGygc8wU9S6ySr0NMj/Pg32rXMY7k2sVkkNNkWgMUQigtaU0+CYmqSXtKpb+cb7F
	NvqiJLi5E
X-Gm-Gg: AZFdTZc5giHGaKE6T+6L387JLMcvfxY87WLZTi6dgn/nZBciPkfOnF47VAOUr/XeJgd
	J1aWgRMJ8iwVD7Lev6iY444LBvvTh4n36vBAh4irkRok9U7PiHvxqToUAslI05xS6K+ovpjNPa3
	T6b+T+XXvE225+b1OOh4xhvPZ81JoU+baQ9hfZjGDLJnkdMV2lAWzk8XE5XTh+ZobkAYrKHPUUQ
	wojaluh2cgDfguOdCRKsp+ARxuaVe9k/wL/aBHE/fdyFzPvuhkHVBhau/EqmxCgWucmBO9ABK+Q
	ojXQv7HaAJq+ytKyzNxO8AEJW5lCBPebpN8D7SA54m2JwZ2enMK5cr1XFmcirvoOUqSWzLJwXYi
	4sw1EmulgR1d59x6wzM8b4VsoyQVZ+ardRZFmdplDzBLfzNHZdjaXpmz2swh1jVEC522VeZzQgT
	VQoIh8KhF16yIJbJQzE/DC+kRZ3/0y+s1CDiffCIpsVNK8sUQgXE6KkpA09j4CO2Vb6kOCgiN9T
	dkOC9gHOD3+25UCsrpQ6lCYxo7372TB+Ly+Cw+wmHB5sLKIOf8E2Y/zBo/xjmrOjUdcdvuE326L
	3GfzQEvKMNaE68JKMs0QsIpELLtSZ/q5V0zz3elf3UUCIsQIb73OukJdfGc3zXVwiazgh4vXEm7
	CbMfEqxpZglAzjGBr2S+5TybWYOmp+A2hq6c=
X-Received: by 2002:a17:907:e508:b0:c52:4a90:fb91 with SMTP id a640c23a62f3a-c564b36c669mr435466b.11.1797276254417;
        Mon, 14 Dec 2026 11:24:14 -0800 (PST)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com. [209.85.128.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681406sm214989466b.5.2026.12.14.11.24.12
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:24:13 -0800 (PST)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so3305865e9.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 11:24:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHFe6bkBuX2G+sT2+McXu7r/yEQdtVoeZoxAdP/BCzg0RHe9VbjTHwlqbpnkqtBYxH0R8aTvbaS8QcgdAfm0oK6A==@vger.kernel.org
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bd8b919cc2mr716935e9.9.1797276251317; Mon, 14 Dec 2026
 11:24:11 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid> <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
In-Reply-To: <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:23:59 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Ur6PKVR64cS1MwcM5x1ZPnLy4fxTs=goWUofRFd-_skQ@mail.gmail.com>
X-Gm-Features: Aa3M54rquXuGpA6UFrsaTLHonhCN7B7eBK7NYcqAGRx1UTqH3IjpFHIH7dhpNbk
Message-ID: <CAD=FV=Ur6PKVR64cS1MwcM5x1ZPnLy4fxTs=goWUofRFd-_skQ@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox Array
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Joonwon Kang <joonwonkang@google.com>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Brian Norris <briannorris@chromium.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tudor,

On Fri, Dec 11, 2026 at 3:44 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> > +  Conventions will be supported with a small number of properties specified
> > +  for each mailbox.
>
> Nit: a short mapping from the conventions to the properties would help
> DT writers, e.g.:
>   1 (RX):            google,rx-payload-words = <N>
>   2 (TX):            no property
>   3 (half-duplex):   google,rx-payload-words = <N>
>   4 (queued RX):     google,rx-queue-payload-words = <N>
>   5 (queued TX):     google,tx-queue-payload-words = <N>

Sounds good, I added the mapping table to the description in v5 (with a
brief note on #1 that omitting the property gives doorbell-only RX).


> > +    properties:
> > +      reg:
> > +        items:
> > +          - items:
> > +              - multipleOf: 0x1000
> > +                description:
> > +                  0x1000-byte aligned offset of this mailbox's client register
> > +                  window within the region mapped by `ranges`, matching the
> > +                  mailbox's index in the array.
> > +              - description:
> > +                  Size of this mailbox's client register window.
>
> Nit: since the windows are 0x1000 apart, "maximum: 0x1000" here would
> catch an oversized window in the schema rather than at probe time.

Added `maximum: 0x1000` in v5 and verified with `dt-validate` that an
oversized window is rejected by the schema.


> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thanks for the review and tag!

-Doug
