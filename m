Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683358;
	b=yvZBlGUUY7bKtL6ks7xfeIW+TcK2HHpMfnw+t/FXI8GdP8JwFftuy5ILJswMzzvhynBS
	 TmvCd7qPrfdnet/hbbflW4eJXBxQ0WR4E1+XqUvjNXlO25YcwPgF76Hr22Voa9p8s+Dw2
	 TwvUi8wdzoWMC8ZH5QjmHUtjDsYTsRfGlC24Mq1sMN4fa+LvZiBDQme/u4U4jFwdxgwMq
	 +zP+pnn1egk4fLQdbDY2ZOMXWRcb8Pj8rL2mMuqKHPvQCNu2xNxVZCJKOnr96r2lR0QfD
	 jG/OOQ3lwq1CAbRtDblzNY5CilUKUPFfStXDvE7PH0veMVQCwLu+DGZDuUp0h2/66RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
	b=h7J8V8xPUvdhoAptXcDA4tc70T9708dhFH18d0YeecIuGIPlK/TwGSy7y+qKfPzamCXO
	 L7p5xgA/KJJwTPjBK7qdpLVFOGIfJCFtgy/N4zGdwRoLWKVGl9WXVcNIE7a5VQzVf5qvG
	 SNZUL4ZdWE4EelGvRYsQL6FXgbvUT7vqHgbgXMSjSlnG6xkmfrEwkga3i4Kc0rcUo4OUu
	 0LMI2BBEFB3bxX0Qv4hi/301FPYW9uOfUBb6IDSWqJm9GrHVLArJC9sWtDyjNS7V/TLCa
	 0h/OPwbfbyNivy/WtR+sGGptRMUul70GQwWvztv9iFdYZ07o4Q0MaQ/GBUf+gkwCpfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6427606A685
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 02:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6427606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56078cd1033so115845081cf.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 18:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683356; x=1799288156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=O7T03W6bU8DRZ3ZrJhyv+cQdObwgskj/JEUKWiTZvFUMnYG09jd/yXAnieJwTl+7sp
         KqLhuRuzj/0UFKVEZJ32WlZfNiLUpe8wrdByvt4XI+z6BEhXH9u+HZqVClifQwKrT5eA
         t8c9UnwV7H3Xphw2iRlAjb4Asa90bc8tgjom37JsR+tp2/TwEr4Cx6MSgWKHC4sZwVWb
         4jWtcD4gPxTXep2c967iaAR+4l1U8mqJUuMDBAotaevutvPRke/UtRAWbOWhln56HQYT
         TWJlwc4n23lxLbJMl8dbw9hCuJB7MApaCUwpAv3CDW2Mi6tue9I3AMk4cJg+dGa6deFU
         NGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683356; x=1799288156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=dMIYtJb9q7w8/SZv2hcYb2YwO+CbJdCa7YeXnBcbGbr9TQ9sjk6j+x9pD9a8cShJdL
         INHsvnYll9bdoIa/+IzaOSiMJDdgx860dK6g856RgY2yS3YJgb3j98rsRmYkLaAyVaSB
         flpiLBhYp48BfjNq6n4XKLtxWE5a/aNS7h9TSi1QtkpAKi9Pi8Bcy1DD1kYFFKFXI8DF
         k23LmsKX8AmcqQWjXPVQxbVIdwjistBMrTTBpRfZWjTfA1CvyLoWgwXRErVTX3lNOXPJ
         682ZhRLVb9GIlG0SeTeszcV2ID136JTeHJZtuyvL3sD17dTKjPcwuh3KIv3Vq9IfdwUE
         AXxw==
X-Forwarded-Encrypted: i=1; AL+hErHffQ+D6G31C7kIOHF1VqcQivaMExHUqHo+veGG+yFwB+ezRleTxVowOvHPX+ed+hG8CudtrP3GNmwEAVAJllmKhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEyKr1Wem+JIn11TvNa6X4AImcrTesb/PZv0HaxcT0d9zi8opUQ
	qFtHOMpNgXtyYPcKuiOZx0Xtgn/wdWho35sCWX8vE/sZauIL0+DvESiP
X-Gm-Gg: AZFdTZfiszV0Em7dWj53ZrDMSjaCiPwpvzHsD8IKLq68huhreM0tuWepzkkR92dIxYv
	n4ai/G9q6loF2z8HsWdVJStUiNtHpvTNNW4gPDLBw4Cm01HN7JRX9eEu6ZXdJhXMnXw7w9wCYaj
	N0UBUsf8i4bKwnDTQJg2Q4kQ90fQw9RILrQbKrBjIoyy8r7LP/2BFsOW7Y+W1B6XcKpwspMg7Zr
	UdwwycJrjGUB4uw+Y8GV99iGRQuWhSW/jz1cFc8JY+qc/MUN6aMeYt2io24a8qCFjY+xCy5N0XJ
	H3wrpl0yFJ0OqSv5SFWE020JXiM/uscsx/y2Q37bgtZYw11Cjku+HV41HKrSvQ7ju6y2IoS4Gxa
	O0ho97q1TVsqL+kvMdAslUXFczuB8alqBZksTL5KQjfSOnpv5qeJgdwx/Llf4+53NZ7mCNAnqPu
	6E4fs+mLDnT83W1htnEUGoWr6oqIWa0C7PLHLQrmYrQMG0nZEHPJG9w3aDkKywFxfE2C9ndzWM2
	vssGo1X7NobQ2vZYtiwEmcs4awPwElh4MsnufK5GY6p26FcHyxX05UEHIYkiS+mg7t+r3UhKIyU
	Pnk5M55y2zPUNG/vUcs9qjWUSjTU1W9tV2QHu2Dz1xTjjYDFKWTIO0TC11R54tF2Ksy7VCoo6L9
	yyK5/X/X6BSBHfQKshvEFNrrxDHlw2Q8EOlhYYkKyFIMUyPkJuedfdJ3JgfKF
X-Received: by 2002:a05:622a:14d0:b0:535:266e:f121 with SMTP id d75a77b69052e-5608f3bce3fmr512128451cf.1.1798683356583;
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] power: sequencing: Add the Samsung Exynos Modems 5300 and 5400
Date: Wed, 30 Dec 2026 21:15:46 -0500
Message-ID: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

This series adds a power sequencing driver for the Samsung Exynos Modems
5300 and 5400, which are PCIe devices in phones with Google Tensor SoCs.
It turns the modem on before the PCIe link is trained and provides its
two resets.

It builds on its own. The clock buffer of the modem is on the SPMI bus
from [1].

Testing: Pixel 8 with a Modem 5300 and Pixel 9 Pro XL with a Modem 5400,
on Linux 7.4.

[1] https://lore.kernel.org/all/20261231021325.365078-1-trijalsaha2012@gmail.com/

Trijal Saha (4):
  dt-bindings: clock: Describe the Samsung S5910 clock buffer
  dt-bindings: power: Describe the Exynos modem PMU
  power: sequencing: Add support for the Exynos Modems 5300 and 5400
  MAINTAINERS: Add an entry for the Exynos modem power sequencing driver

 .../bindings/clock/samsung,s5910.yaml         |  45 ++
 .../bindings/power/samsung,s5300-pmu.yaml     | 119 ++++
 MAINTAINERS                                   |  10 +
 drivers/power/sequencing/Kconfig              |  19 +
 drivers/power/sequencing/Makefile             |   1 +
 .../power/sequencing/pwrseq-samsung-s5300.c   | 523 ++++++++++++++++++
 6 files changed, 717 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml
 create mode 100644 Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
 create mode 100644 drivers/power/sequencing/pwrseq-samsung-s5300.c


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0

