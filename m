Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575992;
	b=bf/VZcTauC6ngoDNGUg+mWcwYBCtGfS5e195LHW3Xe0XrHEK3cUWwLVc2BrNtMPgLQOa
	 LY3e+ZdsHdecC3wgcvh0jEgCDxnM+KFpN857cr8CbQavuSNPBND7kD+s+tpEoIRaIoDMb
	 mViQ9US9we1Tq8ATbBe8aCfWwKFuUn20heBAyua2IVwY5VGr27LKQA3h6BVxE0Urxl8L3
	 BnAl3V6ref8l2ogSTf45ViYj507/NxxpiQqac/ZiNu3Hkq0dN0EW3MOwduVJU0ZAyqgVU
	 k6slNt38vnj45VmzIEYItXztM/0wDwNLaIZ7EbaOdD94EBK0MQe4o6yzHy8hZZdhgfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
	b=DtfGn31VnZHr1vx9WYzTGMvW7IBLsDMUe+sthzGx1NpCQu9Ep/kwy0p5W957ctSP0457
	 9wswh6qSnaRRNQG/y9+WQ0d5U1nkvDbV61d8HqXaRfcCo7KZm3RgmHT1geFpDzpDK3IDQ
	 JyT/wXLvJc4BlLKUNDWfALdkuZxAjUz92XE7rjFwM7qqdEOp4ZVfFFHfmvaab2wq+6zie
	 ozgOh0dNacBxrQCTuUcFgv2Pl3W2vS/kMhAia2uHmDzENGnpzndVi3gqvo42JWi+x6GAZ
	 7AN/UGthFyIWULmRmzkGHWclrUc6qnCXw5if3/TJDLP4cSnnPGuSwdHooXu1UEM8X/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN83N8zG;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698D5606A335
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698D5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN83N8zG
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952a565e2b2so449917785a.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575990; x=1799180790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=KN83N8zGqO8luoOrd4DTUisl+KAHRv5BX8roXlHMRnsmX+J+Eie39YjyEh4ncm2K4P
         dQb5x4P63y6GYVROFlhZ2QziZZAhpysNdmb9gAVrjSWPLWrlhXrFhC2G9EOEdBqkSTYj
         s+Jjh/hh94EL3FrcdZeXlKTjuVgcO0YSruxIxzW23niXeJYsXztfcMWqQGrl9S3n0Bq1
         98fkGzdSY42q4OHiMHxWCFY9GLMk/TS04lTj4yqrerly7dyu8CHyXoHPprHoKOePBpJd
         a12oXUox5x4EAvCCZJV3v/SfGepCYzbhK4hb5NAG0dEZj0UeH9oEcKtji4quOKutapDo
         I7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575990; x=1799180790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=faUfEeILmKkp4Dq2Dl4qugfwnQB0Ghj9+/n32JZrpJ5G3iofHWvCJM78siAaqNLRSU
         8EwBv2qkcKd206j9YfR6uOZeIeMcWM+20gpPEW0sxxWpgvQzNEPfHW6/61kPWrFl6WJx
         MI0nwhtaWGsX8zeXfvXKMbP2GJJZ7lKX4sbqzlWa0ODJze1uaw/SAhOygiBqLalDdYvD
         jnl+KUGnGAdLf2KDBJc0buz0JXpsKz6WWOHqB3iYuobNwrCvX2FaeuLsihMQO6iS/t35
         uk+5bf7l06/B7Mnlu+wsI4ltqCMdTEnqtxP5P2nrOX5pXErAz2DA7D9c8jqnx6IzPPqb
         //Bw==
X-Forwarded-Encrypted: i=1; AL+hErFxXWtAt3eXmee0mX+sK/1MdVG0mUCZq/WBuBNTprNTf7CvQA1lbDVxhMpSC8Pyqqn7aVjpnJxF9hHvDttPjvdA/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGO1emjZBIzN79dd+Ztze4pUs0Pmj89FMIdTMBYVAd7+p+COHSG
	xHiOgWeGg4VDke+MVpbnhGEaWzZFGEDG0GM1ezcva3/Yq0Sj6ZbDyOvL
X-Gm-Gg: AZFdTZcU8RmQ1dHZmXaM6BM48YzrlvHUooyCbPfN/NbyD9mU5+Zu0GnuBz5muyL9rAR
	FOLdlBMc4/EuNOJGmIN/s1LA3KLoFaVpXCgrDletuK40y/m4EHfmoGJCuSOnkuTmM2+sxBK8+Si
	IE/TM4mEGdspOjIaxqbq3P6X44Mjnkpr19CHnE57z2koq7F+K19ZEUwEsFWihzbpteHvmcAQBz/
	S34ak5p2/yC/u9stS9QZ3mwoN+8avBjaF2C0DB7jEkLTwX/UTqlBg4kbf3rqTQlPfnwuQcqzT87
	0ElyrQgYYjkkXNDWQF7yJrHexfMY/Yif0hC+TjHfECOavCV8P7Gh9tg84OvQ53yHvhqjx8fyX9a
	JUIShM5ZXO71R1J5tUT40zfnoly9r76A+socWbZIVvjjUDbr2FF9mAHfACYkHHGblMciAz70X68
	oS7qfFhfrfFLNE5++o+91BRkJKyJbD/Be8iCDWV+VsJ2bQNNfVqog76r4CDwVXN3kkWZrzYJStV
	z7jgI5SMJ/Q4dIOh+744zhvTQ9buxzDaXZFhSWhBVjV2B8NaVGw3XBcGC4GPHLTv4JL6XR0i2r6
	2bMYCj/UBEOMovjfkQ1T34/cNixYAFQ4B94wquEA29nHT/VztUQX2+57SWqe83AZjiN9t5r+eqO
	qCpmCCT0jbVikkpcqhdoL9N8Cp0kAisIpK/yTHP1akn7b0Wj6F3DjATe3OFsf
X-Received: by 2002:a05:620a:471e:b0:94c:92fd:38c8 with SMTP id af79cd13be357-9562ec8fb0cmr4923313785a.82.1798575990484;
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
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
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/6] pinctrl: samsung: Add gs301 and gs401 SoC support
Date: Tue, 29 Dec 2026 15:26:21 -0500
Message-ID: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

This series adds the pin controllers of Google Tensor G3 (GS301) and G4
(GS401), which have the same banks. The three controllers in gs401.dtsi
need the PMU support in patch 9 of the SoC series [1] to probe.

Testing: booted on a Pixel 9 Pro XL together with [1]. With my development
tree, which has the same callbacks, suspend-to-idle and suspend-to-RAM both
work.

Based on for-next of the Samsung pin controller tree.

Changes in v2:
- Rename zuma and zumapro to gs301 and gs401 (Krzysztof).
- Make gs301 the fallback of gs401, not the other way around.
- Store the wakeup interrupt numbers of gs101 in the bank data too, and
  remove the counter.
- Move the system core callbacks to their own patch, and skip saving and
  restoring the banks in the device callbacks when they are used.

[1] https://lore.kernel.org/all/20261229201955.731569-1-trijalsaha2012@gmail.com/

v1: https://lore.kernel.org/all/20261226165841.95848-1-trijalsaha2012@gmail.com/

Trijal Saha (6):
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
  pinctrl: samsung: Store the wakeup interrupt numbers in the bank data
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Support system sleep in the system core callbacks
  pinctrl: samsung: Add gs301 and gs401 SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 ++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 221 +++++++++++++++++-
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  34 ++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |   6 +-
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  57 ++++-
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  15 +-
 7 files changed, 352 insertions(+), 51 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

