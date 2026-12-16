Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451705;
	b=kaln7XQ2YPaNMrx21MS9xngQp0qqKoXKyMoBA6+veseytb8g6QDmBBxoqMmg0vPJmvQy
	 U8FOEnwhlc01sruQSVgL0Y5fwHiXxV3DYeqPOpxkGjdv/6j+S16LbAsp3P/abuu6x2Wg/
	 6029w7ySiMS+vMTU+/mhrR38dotLavEMQopnK5LtejrcB5qdmofamNSWZvtnUaq9QJ3NI
	 T0kXDsZsYOrar5n83G+trv17pbOgq5QrvVTumqWR1VpXxR0i7BUIreWF7BKamH7NjMKet
	 4yqh78fkvGSjwo9NNOhUSyhV28/PqpHwsDUUyjuehYMr4FHaGbc6MT6nzCWB2siFHbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4PW1+najewFBns2TuS2yx6XMeYrFSVrGaTgJLTMemo=;
	b=iHSGrBErTkW84dS7qhWaOARY643Aw9OHozB88crzt0FgAtkuiFLg9f4B8KveCyq2mMCf
	 +yPYkTWzQnj8oR224K2DbjM6iXl0Olg2AlKkrn3zj+JGljlwDMmQdO/UEGG5qUgpsIf7V
	 6z1B1dKWe/g4MT3mnCfe+2rMxhUL+i2ah0LjTt5uZ3ZEKAMFaC8wKHow08mvch2DmSdXO
	 Dyfxsl1W9+aYuSDz6vP0axWKQb3qKw65k0qDa+oXx3cQgnYy+2irqvpUD3qpSIjEBvoT+
	 WfiyV6KHHBsNJfrHXu5XUHffradP68FccK5XQ8XL+s8GZRwCf7WZjObIfkGOgxEZ9LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzOvaA6o;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F47606A685
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 20:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F47606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzOvaA6o
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566cf8359cso9870366b.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 12:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451704; x=1798056504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4PW1+najewFBns2TuS2yx6XMeYrFSVrGaTgJLTMemo=;
        b=vzOvaA6olHxZAeXnPOe0ZuND8MqBdnK6LVeUo4Uvaqlzleb57HsNQBjMRLMHnYwoGd
         hou7gskYbxImN3EKWykou2lWPbp/VfyFlBLwOLlJXz5MXWuqPsMnb0yyzcALqggtEOIg
         691y0l4BL7ivI9GFYLqSkkg4xcPCC0FG1fIt8h7ErbFY9NePch1bHv+9tVCdkH+oXEAA
         kXP3PpcUBWbE6rMRRponSGJ0u/ypyBsRHTqVAHzD9YqFu2Zt5/jhfMQFhuDzimnJ4Kp3
         9wvw1tsodEl5rw9+XlJjzTQUZYReFgQXxdFy1znU/uUZpkw+XPJdMkxwYzWaww/jV9cU
         5msw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451704; x=1798056504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4PW1+najewFBns2TuS2yx6XMeYrFSVrGaTgJLTMemo=;
        b=npQFWfeGFtl2Uh9yx72sRBR91gRUEKqusf6qrP8BHNZhYj10JAxVhaXZ1CZfFWYGIO
         FIeGBIPVSSqk3thbWscbm4ucR8kY4+BHWNlqIs0631CYyxJ7rpOo3MMx9tEBZ+LG41oH
         0ERsMv0o6xi3BRDCHgrdxokilHLpcluEfuVSuLENwoA/E3iYxjYGSyj+DQrlkTEELyYj
         zQ2Yv3ZYlgF/DRbDTOCZsSFOPOU8CU5kkqT218dk9tSqessRXtX7Bot+yD32kjxxGvtI
         A7LmfyTm0V5xXk+Vi9DIa4CaPrymTiEKdnWp4WuvnKLMT/sBghvgfYNrq6Q7rrN3KNuV
         g/Aw==
X-Forwarded-Encrypted: i=1; AL+hErGSmH2Go4EmYyvS2L2aVrTRZdHbVQKJjVbwtUfAN4h7ZXOOwLiJXjPIWxCZTvA5Us7h69KjwztjofzYowPIZBH9ww==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8hLXEtU72N8nCbeMxFgFM4G70hDbWjAv8T0USiGq0MCj7KiFu
	T+BDbiaE9twXV8AR36h+KZlAu/ImssR+t7KnIEnvaKbrWmAdiIg0hJZi
X-Gm-Gg: AZFdTZcYBLPZ0Cxs92il9iprad5t6rN23gDFhgLLtZQyBLidkG7JKMJAgMz9w6T+Fss
	wztPzh++I1hSLrVuFE4oBVVzq7+pscZYLGQbWmmRAeLv5yFn907Tj6PQhpYxduvQZFDiYnpU9qu
	0/6HZdx6iuSaVFUCp7r7yrYv1AnrZFCbKblvgznkqqgDkEcDjVif8Y3vdJ1nvsrcLORaNyEu6UQ
	A4DVuI/RGVDuOPXUOI5XwCexPoB01bLWHWm83QPSKKk8ZhTUOBP6tD/QutSAzan8mrjinPRnBzo
	SIAfAC6gAlPwqKwXOK1bzeg8maQk8rUmnN6E1e8zyBMVvLo57iMEf/RF4zqdvBA5kOet9F2Shry
	gmcF0CWVqJ16ImqoCIeGOJWqXnLnx7opaiyHQSMAGPd4U7BRYh80eF1MF95EduPoTT+yc+HC7hS
	cvhz3HUcUO3/osv0C4kWcZZ5eEjwff0UeWkx53SjRv3+EdUxyY+9fqsd3UaswLe/RaTAc7j277h
	FxLlDTrBGFa94s2MLEKcruZMXDUmZFYa2ifmyKD5SO+BxsQzinqyMVcd7BPsNxalrCTYI4kEBe1
	9pp6xZx2sWn7oZpwPpU7OBzzZ5+we8W2gj2MCDE4sau/zNhIt7WpM442po9Mc6gnOgOqgQ==
X-Received: by 2002:a17:907:3d4e:b0:c55:53d9:bd53 with SMTP id a640c23a62f3a-c566e482d43mr343647566b.31.1797451703706;
        Wed, 16 Dec 2026 12:08:23 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm109986066b.54.2026.12.16.12.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:08:23 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Alexey Klimov <alexey.klimov@linaro.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sam Protsenko <joe.skb7@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
Date: Wed, 16 Dec 2026 23:08:21 +0300
Message-ID: <20261216200820.3705962-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com> <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alexey,

On Tue, 15 Dec 2026 10:35:54 +0000, Alexey Klimov wrote:
> Well, I don't see any data that confirms that APM is Cortex-M based.
> It looks like Cortex-M though.

Agreed -- I don't have a documentary source for the core type either, just
the look of the firmware. I'll drop the specific claim and call it "the APM
microcontroller" in v2 so the comment doesn't assert something I can't back
up.

> How to reproduce this?
> Or did you manage to pull ACPM logs somehow?

It's deterministic on the XCover5 (SM-G525F):

  - Leave gout_rtc_pclk gated (the stock state once rtc-s3c has probed and
    disabled its unused pclk). Then power up any of the APM's coprocessor
    peers -- WLBT (easiest: bring up the Wi-Fi stack), GNSS, CP or CHUB --
    and the whole SoC warm-resets about a second later, every time.
  - With gout_rtc_pclk marked CLK_IS_CRITICAL (this patch) it's gone: the
    coprocessors power up and stay up, and the 1 s reset never happens.

I couldn't get the APM to emit a log over any channel, so for the "why" I
traced it statically in the ACPM firmware image instead. The routine the APM
runs for a coprocessor MIF/power-grant request does an APB read of the RTC
CURTICCNT register before it issues the PMU grant. With gout_rtc_pclk gated
that APB access has no clock and never completes; the APM spins there with no
fault reported and its watchdog warm-resets the SoC ~1 s later -- which lines
up exactly with the behaviour above. (That 1 s reset is in fact what I'd
first misread as a coprocessor-side fault.)

I'm happy to share the exact image offset / the register access off-list if
that's useful for confirmation, or to fold a trimmed version of the above
into the commit message for v2.

Thanks for taking a look.

Adil
