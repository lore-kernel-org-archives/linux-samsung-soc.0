Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075873;
	b=XICIDCfjOwnZ1XE7yb4Vo5++rP3khu7ovSr4zKehxfKQ6LfDmaBilvaB8yoZLfeGGdb5
	 A0sr759pHINz+95GT8Zk7pUawaaQg4/JqVbQt4JI7XjTIa//7ZfmPBn60fJe2eki/vbhK
	 TEIupKwg68mFwu2bZGfiS0t7Y7kFvWNA/OgMdPMCAZmC6dpC546IE53uDPY7Xl+ltOCaA
	 M8bvSl1dlIzimTF46os5sO8x/RtuBTcujLA1+Bp5whDxC16rdB/wKCvh2S2pW8suNJXv5
	 vs4bRplxZJ6+imJS8SMAa7SLcf0Xf06QK+UIldNX0Q/G4CZNXH8Xz2gLXhulqdqrYsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
	b=k1iJIHkeU5DUVbJGIv08+dTZoRe3e9F04uyMCjHC0KVmQv5lM2iE1IjqIWDy+pX407F0
	 6L8vOROZbnyNQlfE1Gj8uLb9YcZwkS9p+0e3ZUgUbjfrZPmlmmOC9sa4RxKPusn+Extvy
	 +Se/J3kZKyXqHnqj9dPiUjMoVAPjBzNAGOzEzheqNO13WaTavd4OmLEOGyzfBCdLb9cpP
	 jNfjmAnnHDXRDOJv9NTHa/r3pp9NmrM8IQpvRkiRSP6URZ1LGLcnQdC/61HTGtpyKA+4r
	 zRf33nLuVZs4VmR6Y4PGj5yqLubD67Rd0Woh5BcBWGewMykqUYowdgYyWzVtf37iGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9Ir28Qn;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941C1606A338
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941C1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9Ir28Qn
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86649c36fa0so2141636a34.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075871; x=1798680671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=a9Ir28QnIKyXpQ4xTcTc5Oo5wKhwjwNx7z0ed37oUkFXTBvXZqT5M5UvOS2xBzDmHz
         Ck3J8NrpAkflIZxg+LitXmNibdpOwbEEdALP4BPoAxcNtd2r4J4dgHpvFjNsT5Ud/MSk
         66iFNquam3Zyy/T/X/kHJF9WZRNRmPcOPCmjbwX6NaRWrM2KlusjNiIGVifENtvk+2F4
         BrFojBgSAJs9XSnH9ZZ+JMyFTK9HDZH+4OUyPq/ba+Zb9AdEHdOwL25QagtT7KYmOGl9
         cWa7dJ+XlQjm5hW6+973rbjrkE0OBluKsys/eukxACC+66veWSUvjBLhOpyq6c8dJ++w
         Oibw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075871; x=1798680671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=YCJjKxYv1dIJCU72hX8HDHPrzI5+29B/1WRUDEQ/atcIDc7NM0pbYpuiGR38pVr733
         jNjkZVxRNmlkm5TVo+bq0TBPaV9Z8224qy+rX3e/tWeHC5t3387NJxh2ZLWou87tfYN3
         dD0SXVHsT21pulaJ9MP6rbslCDvXWf9jPRDWIg5j5UrlxVWW5ExD1YVWotnluMt0vAiE
         8ebMoTyjvfQ5mO992lgL95PN5RtHb+6svVgW2VyZu9uWGcmNqtubPHv9ZyG5f6QGImEy
         rRWsYysM0ytIXjaAX1cE67xgL+cjawiBF/GASKYdciFd88ft/N8PIamKWmZrnQBPoCqd
         5ICA==
X-Forwarded-Encrypted: i=1; AL+hErFJJI2V9OmB1dAiOSvkSzs4V+Mg6GbPf8S6W0B1CJTYhQvkfHoKHHY1EEn99MIgYZF9gShNGEt22HpmFeEwNYqzxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlQ3bLCA5ceUKwuJRW9nBJCHT62asWBa2IgdDIDq2+jVxxoGc7
	k4lC/o1QEI4E3eNoN1ibZMrZSYn5H0HxX0iB9w7rcKTVxb9omBCxqySA
X-Gm-Gg: AZFdTZd2PjMQZpfgo6RlxuPMj7sfJpDbgb/lzc58495v+sG7v16oVnFfJX2rabROAry
	GTpDIUHLD983vD5Two/IPTIY+vZhqHngfwT88LuG+a4wWRCbTL8Cp+gp2FqqzdPALLzdbR1KomL
	JLhah8t2u/0uuW1NmfEOerlvj/anQXWRuClIP9GtJAzYkASbNv8oBITQ8V6h2EiYHXo8gaY/h8P
	uT4rQ1/F/es7b2vqlXlyNPY5Pty0fO97/ztcUP54Q3NDpBUbkWGMDnWGGwZ07PG0Kdh2FZDa5iU
	PPNm8ADSNNUufMQI7MJrruzJl+/q0uKG23Xi2uWwE40a6z3/Yk1D+cEgZfzcD6FlMbuGhGxInB6
	sB7ypzsbjR3AJAzQK6A6vH2428qXpFSs7Wkv1BOMrbVmda9R1QCg2SZ3PMplefiqKjhNoGdkKgW
	IPJy//bP3J3HEuL1dWdEDCG75Hvd7ks+tD4yxUOBP/qUXCjVAamz1qpJ6q04w7XxL53BjuPg9dX
	Ce6izwlKXs86TyKWvWLHnHZDat+ACOwAAK1jcsVvjs3wWVB35+kRzskBlmu5poJ4DHYgRPVt+f+
	fp4t87+dM2oKBoqYHTVntZMw1W6TvD8RJ+uLol9GlSRw0i43gtZtYmFimESfPjSQ7htOvOlFlLB
	WSAq0cLeVZbb5hRDMT193rQHFMla+6uTBG8vhxwwAQWbY2ukk/zug0hW/IDKV55Vp2I2MofdkqN
	UWbsFdYAL1HD76
X-Received: by 2002:a05:6830:4414:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8667b3eff94mr6333829a34.17.1798075871514;
        Wed, 23 Dec 2026 17:31:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:10 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 00/12] clocksource/drivers: Release clocks and mappings on init errors
Date: Thu, 24 Dec 2026 01:30:16 +0000
Message-ID: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Several timer drivers return from their init function without releasing
a clock or a mapping that they got before.

The first three patches fix leaks that happen on every boot: the tick
clock of the Exynos MCT and the unused third timer of Integrator/CP and
Integrator/AP. The others are about the error paths. The boards have
other timers and go on booting there, with the clock left enabled or
referenced.

The patches do not depend on each other.

An LLM helped write this letter and the reproduction tests, and run
the tests.

All patches except the one for arc_timer were tested on next-20261221,
on the QEMU arm "virt" machine with test-only device tree nodes whose
registers are plain RAM, and exynos_mct on QEMU's smdkc210 board.
Before, clk_summary in debugfs still lists the consumer handle, or
/proc/vmallocinfo the mapping, after boot; with the patches they are
gone. For the error paths a test-only kprobe or an incomplete node makes
the init function fail. arc_timer is compile-tested only. Nothing was
tested on real hardware.

Yuho Choi (12):
  clocksource/drivers/exynos_mct: Put the tick clock after reading its
    rate
  clocksource/drivers/timer-sp804: Release the clocks of unused timers
  clocksource/drivers/integrator-ap: Put the clock of the unused timer
  clocksource/drivers/imx-tpm: Release the clock when timer_of_init()
    fails
  clocksource/drivers/orion: Put the clock on init errors
  clocksource/drivers/pistachio: Put the clocks on init errors
  clocksource/drivers/qcom: Unmap the event registers on errors as well
  clocksource/drivers/rockchip: Put the clocks on init errors
  clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
  clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
  clocksource/drivers/arc_timer: Put a clock that cannot be enabled
  clocksource/drivers/arm_global_timer: Put the clock on init errors

 drivers/clocksource/arc_timer.c            |  1 +
 drivers/clocksource/arm_global_timer.c     |  4 +++-
 drivers/clocksource/exynos_mct.c           |  1 +
 drivers/clocksource/timer-imx-tpm.c        |  5 ++++-
 drivers/clocksource/timer-integrator-ap.c  |  1 +
 drivers/clocksource/timer-orion.c          |  4 +++-
 drivers/clocksource/timer-pistachio.c      | 16 ++++++++++++----
 drivers/clocksource/timer-qcom.c           | 15 +++++++++++----
 drivers/clocksource/timer-rockchip.c       | 10 ++++++++--
 drivers/clocksource/timer-sp804.c          | 15 +++++++++++----
 drivers/clocksource/timer-ti-32k.c         |  1 +
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 12 files changed, 68 insertions(+), 20 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

