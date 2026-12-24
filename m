Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075894;
	b=JQKqUFqAnCjAmlLj+a1ksQXbVin4BGGO+2ppNIpG7lcQPgSoQoyUOuCKwsvnx0rEuJyv
	 lj11zC1Vfxqq61Szs0czh/hImGph3IJ2Qa4Cq8qspZgydDD47MpePF7IjLvXJ2DJk1PPO
	 VOx0YdG72s2UXgOuLfx2IcYRACa0KMHAV9GyWAr+ZLazJqTLkBWpOGgm3L+/9kH1S6qQY
	 Kua6k025/UO9bSlxE409D5dKHS6A3jtBspAB5z462+GqDnmmyCQMQREmJ0Zuk9PttyP/0
	 GkSfAPN4W7N8SIQ0C2ku63VkOroedddJ5QhsfyVeDiR4VHjn11pH24ztYlwSZltH59A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
	b=CZHdoogFC/wtObsdnRTMAKHpaUbahovi4s5NC7K1UyMiYNcaqCV2ggaVHsRReGmmpP5a
	 /0We8ywQzaJcfJ9Q5VpFi96kj1e2Mpamci4NXtQWRWut6vRyx2fgrRvCl287IhlbuNOU8
	 ER9JL/KBh+IDOi7NZAK/1CBqsMtT13cKf6KJefS07uexbOKEpIRyH0laSpnwBkInda4pT
	 u1ItWhTrkgw83sQSBua8GIAl0JrEK5jHSdZ7NpDZRa/JVnBbDnctSuZS/hOig0ysr0RWt
	 9SF5byzu4lVXO+mmXlaJDvt09HqHMxpUT5aJ4nP9C5uMHsXXxOV00KTk/rWfe5nJX1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chUEx1nc;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A6E606A689
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A6E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chUEx1nc
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71ec031ae62so1433291eaf.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075893; x=1798680693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=chUEx1ncZYdhJ1vVhgu1fUe/SDmKpIje3dU6Zcp71C5HNeRyaVhJl7YJWpIfXfqzlx
         AU8lc32NgfTkevBqIRdqkU2og44GgGiGKOOkubCSIBdAFS2QMEmz1J94ma1/uD6CFUad
         4KKr67u4oM3hUEyQx35SwLALTFgxXaSoWBj871zyifSzxF5cKlb95XJLXxJWHCP7h4uq
         UqE+ISjtmMD6UYu8jRnVCrhJ7oO76xKFzbGTbWp1AwwolVMA/fxGRDEolK1Wo9YaF3F/
         Kkzpn6PSP1Dd0F3nz3/kQR68PiKi9fcw6COlCE+pQxCYxiPA6YsYRqq2SmXaOG+kadsq
         maCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075893; x=1798680693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=NZLdDyd+G24+uy9nlRJkd7Az89d0lIyg1YPfwfoXIMGpmzOwzPhVbyAubBjfz6lF7a
         MleP7V8Lq+i4cIf1xSTWTpaeKDN2LO/OJX1M2ZIj+ogtxhoxgQ7qYawIWGNZHPehxceb
         Z/OlC75aPSQfRavst/AfHYFpL7fl2xWGaVz1ugifpbgbNpimWdbFLw5LjN0TnaLbpYJy
         Xiw0j9pvFygj+NBOPus3WktL8l41F750bYYmP6BMLGs6oJno6NogUzUqb8eQAbOGdp/B
         K2+DU5Zo0Bie997tbrju/tBZjwmGc0BfGtT28bSxOyWPJhMZIgps8l1pOQ11Zw2AGcbF
         Bx5A==
X-Forwarded-Encrypted: i=1; AL+hErHfMo/BIl1XDWq76GcxW5qI27VUnt84IwoaqPwA9gKBDNrzeub6n0wfWM7KVQ5YidsalUjoYIfDOTsWGfNzRXHcHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFAcLDBfND8KonaeqLo3CTTVt0+jOACEo/yX5qXToHDRau6BrsX
	LRv3sGGXKwsgQZueCxaF3PkZBxJzUAjUYlXd9/cgtk3eE17Yb25O1OJN
X-Gm-Gg: AZFdTZdmkYJX5/HE6bl8eTf9cAUPul/3o56g0g0/f0oyVPFFc2wdXVWjnkcw/C/iP48
	plV8CxB3PCODli46Ricrr45UDNnXk6ScuSU0/eM7hSpRV2DbJIvg1a2pwj0jYfLAwGUHS1LGaxM
	jkcPShw5VE1+8XeY0DQ/G+QGenEv04bkU7ngIlCGufNTt9UjN4AX23dqhYz0CiQglLVK+wViF4N
	W8jDTqcjv0fS6uTtA+9RC7qzhh0kfJsvXaaZEuBbKcpmSvaIZywd/ynOqeGvDlf/IbarU6FqoqM
	i6k2nWlUufhoNe1vdHdI3CuitlIiUOn+NfXQ/dBav55TBX5RScPIF8+c2gO5qIlEJAJpvKm3lS0
	MBOhbTvuAKRTklqNWQnZzJQnA03gC8wBorqNza0MrqAlWMVbQbQ06+QWLR0iq6KwY837FeyAia/
	4z7xdJXtMU7BX8RCwSil+KhjVeZSu5271CM5uwf+bH82HKoDS0YIYODU6dVzgpgUGUlFJjU2s9/
	Er7JU0JaqZ6rR0UKMgRnT4cQKZJJVQVekNjGT/1VVg8cqcUrNBeewvNKy/iikgk0bawpG86ucAq
	hq8LgCBNjAYZDKymokhJjr2E1ztJBC5wudVx1hVI2ADGC9xOivBTNQhB+6x7AM7mGR7e/jFPt9Q
	LNn1M623+QptjJW1lNxvp2s3x6BD+2GVN0RvTbJs/8a3GAjC/YO5TEt54xa8a891L+IErr3o/4m
	bsF7qU+AH2vfyF
X-Received: by 2002:a05:6820:1502:b0:71d:a81d:7d63 with SMTP id 006d021491bc7-73ab49890d4mr5792205eaf.0.1798075893501;
        Wed, 23 Dec 2026 17:31:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:32 -0800 (PST)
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
Subject: [PATCH 09/12] clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:25 +0000
Message-ID: <20261224013057.3518964-23-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

ti_32k_timer_enable_clock() gets a clock and enables it for good. When
enabling fails, it returns without putting the clock.

Put it on this path.

Fixes: 46b30515f97e ("clocksource/drivers/timer-ti-32k: Add support for initializing directly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-32k.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-ti-32k.c b/drivers/clocksource/timer-ti-32k.c
index a86529a70737..115e6d27bc45 100644
--- a/drivers/clocksource/timer-ti-32k.c
+++ b/drivers/clocksource/timer-ti-32k.c
@@ -98,6 +98,7 @@ static void __init ti_32k_timer_enable_clock(struct device_node *np,
 	if (error) {
 		pr_warn("%s: could not enable %s: %i\n",
 			__func__, name, error);
+		clk_put(clock);
 		return;
 	}
 }
-- 
2.56.1

