Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304332;
	b=m/44rOYmctk/nFkRxoMeTP+DHYEB3l5DzlkjFgDpC5KPdmlyTZ6vV8N/STMsIt6kxV7i
	 DKOONWEjpS0FSFnDzvuqpSj21souHdh7F0PC0cHoVenOPhrm8c+yXyqc8QuesQfuBC4Tf
	 Ks+hK8Om8T0CQ8TCjumGLMEcrxHPSx6NpdrewzTcK2n1PsCtegLZ2gTZ5QWRRUG2VRkCo
	 FY7tLcfsRzh06YklcGDMrWAG/uh7q0C5HlKpJovAM5QqK1tl84SOtNm9BgN3cB10Fgqwn
	 owpxLk0JRjtPjMfQAZH7Eaa0bcoURRq5kKubaU66ixXh62g6Q0wOSxEMHdwXraFIi3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
	b=Ncji1uAVKq+UzTI2gPqSzr7eZcPfs6TLCN13zZhYkP9qMpXg6j1Ec24PaPEV/H1/Nb+5
	 AMsH18AMx83DJrPGasKizHwJqv6ce2SKVhqdzm5bvV15ZTmkMdYH+V8CnM68uySltM1tL
	 Xca+DF+Id5pQxk4y9ZLZ3YOhnXRu3+JyMeaPVv8Cd5/lsXZpFUR3c6h9Fe/teM3iYb405
	 6DviyebnspXVCzDDR933HIzqjqFkOA6AaEQVYInsla99Ibq4GNU+Xpq5mXNuqcoXyfwUr
	 ZFAFdoiEuxCMxsC3Aw0ziuTouXhj6lOgERdAElrDnj2/6PPxDZMFryFc0QMwSNodpyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVlUFnhp;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC1F606A321
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 16:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVlUFnhp
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-924bb787515so36932306d6.1
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304331; x=1798909131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=GVlUFnhpdLWh9a2gT519qV6ygBytgsHiGJkoNsWvPhfmlXHxltmviijreXhOJZfWWR
         lUkzV71dE5nUxDdFNx29SrWBrthu6g/AoDSt1u7ztg5uXP2Fi6n3Kxc2eb1lgQ0MKh8V
         9xEYOz85Dxq7cU7cGo+gyIP53c4u/Q7BXkhPylBfklr8mkjq3Q1O7GUATb8Mx5Y8q0Ah
         oziTu26M9+ZH5c5BTVADP09f5sT2sq6Q/MtSZ9hSnN/zmHOOE7qSMaJQWMkiZz5wd1b1
         DT8HfxCxEK+oq5HAZRzVmeYXs55cQG5cOm+Zy6NrAd6Za+tLHO3cdEBYuJowXKjij3Do
         d7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304331; x=1798909131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=P/W8d2y73IaKqcodF4BuL0EFgdRUrMm80gYJOtU1gaUOQ83wb4M3qDm9WyEFumjNA5
         614TjBzTBBoWGc6E4jwytLOpmhiKRPhMaqxedYFi4iTyJinUpzcBFD2YR9XKQ9OF70xv
         I0Ck9+uiqzIqe94teVaDbSLaVjU5q2jvxSV6oIeZBPTjVx194RcvaNW1E9bkEqeWEEKK
         57CNQ+crUEmQsJG/v9Ocdj4tP3T6WtcW6051dH6cFuLZ91MJ8+2cns2bs9j9vQT8BZp1
         5Aj072oUhbfJEuWpZ5bEgFD7s9JVB3k+0FziLEmANUTxKA+b0dyWtV7Uzv6iPiIDSIbT
         LOtg==
X-Forwarded-Encrypted: i=1; AL+hErH2hmor7vnrTNQFvo42/G0GT9XRn+hfVHYpE+tA9rT/a42p7PtoTdRW78CSsgxYGPalqXXhFvvU8/Qr49p8duQJ0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFu1SYAeBEM+aOb2eVxsdqC67LetVax+uvf+qAu/4eIQGQlSwZJ
	wXwCNHuqSAlV0EtxWOccAMtBpCMlHzmsUnSZ+VuL0fek/nEn30W+scn1
X-Gm-Gg: AZFdTZdgbqpal/Iaz1tU/sv8FE2kqXfFeCSr6PgnZdkkaHw0uFSVH3o+unpYFIeJ2F6
	rtPXgk64Q3MTwSddkUCwR+MKAgiT84RkGV2xLSTYGhOInNlp1xJyNUhAuZBpTO/uPJU6XwtskNJ
	OF9uHWSNLyZ7ULxx65eog9FKem8+BxNPIGizEFnxwZvgLaDnp+3q/kwjKReIeFXIxs1bkCOwvLy
	ijpaUOz3e26if5W7ltUqnTTSX2m/9V6pEDd2/t7lR3OBy2rl2Ll3X4zyTS0SDQm0wvGVsd0nRY5
	F87nSGT5VNz+aLnk+UmpzSzG5k3+h8aOjgyhG52pv6eWg4UqxNE6oSEbTa3SRUQLOIR2aO6upVD
	WKvnufMTfpwwd/Au+uAPQw4YTCmXq7lYAZDVJ0f15xn70sJx6JlkvjFwO3zkWaSk8yDTVqbLGks
	0n/b8C0t7VLZ5tN3MGnGo+zXN99s//J5SrrOnOWlQ1bRv/LX2fz9QuLRKDIcLrYNuVarfEyhsYX
	+txmpvP2bSQhBrW6Xz3OF9lo6UV9QR1i4d4a04TStMgwUjmb/VC0s8SlqL+HUBg4rYlEmmxaRAw
	4Guz2NXqylJPIi13C8lyq259ZhD5iJ2XLJ6p/W5QFdCnF+5gF/xXGlu99qt8eDYJhnMs8SyGTAh
	u0WaNp8uzzaThjvqctl0SxTgqAeQQ62d0IsU9xGHsHzJct/6wTfiTxoCTzfNi/GHDATbOI0AXwl
	CieoVKg24h1jytwYeGM2GvTJxjCNkwVipDAcLH8JJSSFfg687jaK7zuOVKTpAcGQnkMHef39WoO
	v0=
X-Received: by 2002:a05:6214:248c:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-9249fc7236dmr274138966d6.12.1798304331012;
        Sat, 26 Dec 2026 08:58:51 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:50 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] pinctrl: samsung: Add zumapro SoC support
Date: Sat, 26 Dec 2026 11:58:36 -0500
Message-ID: <20261226165841.95848-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds pin controller support for zumapro, the Google Tensor G4
SoC of the Pixel 9 phones, and compatibles for zuma, the Google Tensor G3
of the Pixel 8, which has the same pin banks. It was tested on a Pixel 9
Pro XL, including system sleep, and on a Pixel 8 without system sleep.

Trijal Saha (5):
  dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl
    compatibles
  dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
  pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Add zumapro SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 +++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 197 ++++++++++++++++++
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  38 +++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |  12 ++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  43 ++++
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  13 +-
 7 files changed, 340 insertions(+), 33 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

