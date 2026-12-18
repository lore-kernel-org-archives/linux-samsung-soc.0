Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588708;
	b=1Ey1sLy3Rs5suj7cdid7L3PSDX+vVgmbT02yFJ35JVKbfViUKZ0s7DlMGsU0DAm8AyRa
	 89oby6UuB9gLAJ7mDO+nBZEphCIi4PFCaQFmNrHEr4QjLdp+3say7e/asKjm5E7rd0wc7
	 dJKVxHrqoHYYDHF4SwXUv0NW9S1mXVUlWnyKw6DXBVdpyqcuz8jIoKLCWtaZ9p/ehajCy
	 yH3fcrjJdQbnecZzg1jTSR+uQGEQd81wc17BEDOAi6yv4v45Ixsy4KgISNk6hvC5F2pXT
	 UF5sDV8ycn4rJQaiwkbu8Wr3LmuKhfhCzdlGNm8AZPe8Jb8/LXHYvLa0YGNcj9vnblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
	b=R+ONRF4ewcrS77ZUlKAh2n5vo1NXHl2B+12iRpVgC8wWrZ2Xc8MvTcDbMBpbgexqH/UC
	 WigIl3FA6qryBcsUr/Kq9TMPR1BMr52H7gRumMrtyGaLELfMYU3ucxNuitLjGXDXhAA5C
	 Ir1bNcK+QVWoEfJkfmDyfDYji7V/XejaWkdE9SoUmJQmilakmPvAQ73SBMYiJfKpl20+3
	 mWRYEoDhH+7QE1qOD2Xy8UITw5Mzsm0XcT52fIQK30mobBG+VtDC2zdhuCQe9YhwORPwC
	 c8kWvodwO9LCxtKqfEU2d6KN+6DwhyMNp2NmLSgQ5aggCjUNAIO5a+pGA6CmtP8cg4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aHxls7a4;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29960606A68D
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 10:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29960606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aHxls7a4
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so2425226a12.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 02:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588705; x=1798193505; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=aHxls7a4zuSIVHz9xS5bjXfcPDArdXG9KxgertEvk8ZfBAjww1SDifl4FY1R6+TgN/
         SC/Cu7sfqvfhA0jWDFt8S15Zz/JuGF0/FzvoEhQ7TIAw8uVH9XunOdandF/8kL3hLS3F
         2e348dagj1qI3qRDEhDjwbuljNlKYUdwS0BRVSMnSq+CjUK5c12MNwXaqFJdN0HT/bSK
         QDtzJjsMfGHNIwmiprfIilTe++gU37g0Qp51NAL0v5Tdthdq7XJXMvz9AgyaDzZ9gnjd
         I906uZKQd0WAUzxdlOOFQSJbdgwdW7aor1hC1b15D2MQmQoXaYgH8VKP2jhNMPoneYfa
         2ZkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588705; x=1798193505;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=bsdFPbRi/Q+3VudM3tkVh1O7Pr9xm2Mu/HBwgTB7fBBafR1yOIYn+8x1MquMkVBovQ
         6qAOqnQem1S3n+CpcPn2Hqh+mVqDvv3ZW1zdojUWMpZ7weag39hVFmwNOyI8ZqQvydOX
         a5MoymI4xMQ25fGarxvts427N5y8APdNwl9YBdLZknQzcvHGJ1kWjI3wnbGqguJ1HV8Z
         YeHyNPZfJJ95DMkutdp67mxih3waHWLu5/crncJAjNBU8cDCJg99VF5RVjOfY5wP8R9i
         HloVoQCFuBMOdeuy2t2pAfAICB1nzpOzZTJiOT1NQy2swLGwsd/ehOEX3Gktxg2vba9V
         OyBw==
X-Forwarded-Encrypted: i=1; AL+hErGBHOg0N2FhfE4gmMyDKBIjztgmvfCvBk2+i3uaktXNb/C0gYpYDvMmNer3SEzotHktuGItDR3dM28p7NPVH/+tDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzDwtxXaRwOxkiRn0CRlXHZ3z2YFAAm5j/maU5z95YS/Z8LTgx
	BN8HblGUiYY++a7jJIVsuiNHmgD5mntqOPf4iOhQBmp3TzrVKQRDWSkjiuIUFqr4Arw=
X-Gm-Gg: AZFdTZcPuPJChy0fFqk15C30NvEpgtkmQXLQRcuNmNsjjGqLsQFZ80VIuwk+DDXZzi9
	8RvdYvt7c6Tz5G6JRv0FPwnvRrjy0bxQP7z1ckPkZDq0Wy4oqXC/R5wjUUXRiZBBm9f49lD9roW
	Vz42GT3uhk9KxRNlxJBKrB8/c5hI32lNU3S138arGks1QB/XqzdnyxJYXujQMLl4AfwEq9j10Oq
	I+8LNW0sKvv+LHbvG734OBb5q52yxfJ58fgIC3SDuIyyfZB16LA5WfuanXv7CAa4e7Qi+0tZIqE
	kdxaGWQm/RRwafjW53sODEOdjw5MFrHwOjvFCj3lJPFlVBfJr0hLyoWCgtgqRbwaobRAor3gPXC
	+JYrqPwygZs7KJKWaxn5BhR31hYVRMdSXs4yY2yb9x1wooC7sljZx+fBtj+hiq1yu0W13XbtpBh
	lp6XrAzHpTpxz/iGTXSKYXZZouEdLPJkfD726XRF6vgGuXKwFqO4QcZfTwY90b6BVlWUgSVbELz
	EEl2Peej25szNBYtgI+YVNYWK7NTwbYY+FU+71Z4iVommqwUtYMpc4u9oioq38lBix6qvFy7g4F
	yocQSxfYLAus7BnKqMl8G6eyuTkbyBvu+LnUCzJSGjEqCsgmoSgLN7T0YCtFdUU/snJiiXs1Ave
	pKauTkfYcrPmwuAy5AQaTuwq+8v2pTPSm+GAjJrE=
X-Received: by 2002:a05:6402:c4c8:20b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6cb35d3f3efmr2072459a12.16.1797588705220;
        Fri, 18 Dec 2026 02:11:45 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:44 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH RESEND v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Fri, 18 Dec 2026 10:11:37 +0000
Message-Id: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

Booting a gs101 platform with generic KASAN enabled triggers a
global-out-of-bounds read during UFS PHY calibration because
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel.

This series starts with the minimal fix suitable for backporting to
stable kernels, followed by two hardening patches to prevent missing
sentinels and out-of-bounds config table accesses in the future:

- Fix the global-out-of-bounds read on gs101 by adding the missing
  END_UFS_PHY_CFG terminator (tagged for stable).
- Embed the per-SoC config pointer arrays in struct
  samsung_ufs_phy_drvdata with fixed bounds and move them to .rodata.
- Replace END_UFS_PHY_CFG sentinel iteration with ARRAY_SIZE()-counted
  tables annotated with __counted_by_ptr().

On arm64 (non-debug build), the two refactor patches shrink
phy-exynos-ufs.o by 144 bytes overall (.text -160, .data -176,
.rodata +192).

Note that exynosautov9_ufs_phy.wait_for_cdr is never called (before or
after this series), because exynosautov9 defines neither a
CFG_POST_PWR_HS table nor hibern8 tables - this series preserves the
existing wait_for_cdr behaviour.

Tested on Pixel 6 (gs101) with generic KASAN and UBSAN_BOUNDS enabled,
including UFS hibern8 enter/exit cycles.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- commit message typo in patch 3/3
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org

---
André Draszik (3):
      phy: samsung: gs101-ufs: terminate pre_pwr_hs config
      phy: samsung-ufs: embed cfgs arrays in drvdata
      phy: samsung-ufs: use counted config tables

 drivers/phy/samsung/phy-exynos7-ufs.c        | 17 ++++------
 drivers/phy/samsung/phy-exynosautov9-ufs.c   | 14 +++-----
 drivers/phy/samsung/phy-exynosautov920-ufs.c | 25 +++++++--------
 drivers/phy/samsung/phy-fsd-ufs.c            | 23 ++++++-------
 drivers/phy/samsung/phy-gs101-ufs.c          | 26 ++++++---------
 drivers/phy/samsung/phy-samsung-ufs.c        | 48 ++++++++++++++--------------
 drivers/phy/samsung/phy-samsung-ufs.h        | 26 ++++++++++++---
 7 files changed, 87 insertions(+), 92 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261125-gs101-ufs-phy-oob-80303a651f4b

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

