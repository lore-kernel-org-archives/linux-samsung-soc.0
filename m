Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216872;
	b=wckbcEnpTV2r7K6diKfTMIyH5qrkM4d/zY4GUuE1LW29gr5whdEpTcamF6mn8Y4V1WNX
	 PbAyc2CSwuijNnLXdDaoZdfECPcdEwdNH/sGidN1Sn9eD+7z8aXs5C6r4yig6IlIEy71L
	 OXW5D4czwbbvOVP05yIHFdWR5MaddKv82J1HJdyxTOE8SjYykiDWZEVdKQwVjghQgfJno
	 vP8fDs5GGijUqlwDPDe3X5iBw5QWeKp3d5oq/yaq2a+G8/YojSPTKHh13c6jJqUQWT9Kn
	 7nsZ1fkCYAyh8QNh3fmtxeoaJng0mKNBrCGhc6/+rahX1jqBdFhBFuM9xXNMi8x2gaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UD+OXEyrexOAkpKb9h20PQfSoR5lHFEBfYpCo4VTWLg=;
	b=POY0f/37Fi4XsvOt1aR9oO2fPn+/poy1R5iNcyNN3HTNTkcDN5z6YJ5fLRBV2FYd0bSX
	 ttXP1oIk9OXH5Pdh3r3X/0uDRCdt8uk0iN4UPm4lGgHpa7ZW3J8otBiTNb+YqIsyH2nUK
	 NEKd0pBZne0Ij9KZGqjmFGtt7e6yVgKICr+bqbKXwx+upytmEhw/hnJvWWS5sp0LecnIL
	 htyJS68UjV8TKOsENxd/oPMVVsebJPMtho9srmpuiHt3hF65vgGgrSD75Jul2/A4k9/cr
	 /OO23geEmQ/YF4iPZHhnSb0LmBgohL8rAQsbGrma2CSC5mBK4yGxOR/B8IFcZyi5nSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOPxs8sY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63279606A321
	for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 16:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63279606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOPxs8sY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f154008758so792573f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 08:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798216871; x=1798821671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UD+OXEyrexOAkpKb9h20PQfSoR5lHFEBfYpCo4VTWLg=;
        b=aOPxs8sYW5KnW3cD/GcjfL9NMBBdu4adWUzFJEx694yvZW9BGNl6EqykIvL7dUbm65
         C7CcxBcHwfROM7RU034B7hbX0OsRG+W9ntN35HMw5+XGjX0GUd/F3wJHdAPF0tLAnTXo
         U13puG8iv+1py5dfeLSZa6y8YcGJdpIOq0OsYGhDXAtellfrUgj47NEl2EGk7xifeVzN
         Tw8W8ebEybTGc9XMSsZ24wd+U9ucq5LdodyYXtUcJuggfC7F99NRBlholszQmS6q8SH+
         aXIxuWoRTqGJEgrUXtW8jGDz9ekWMDqxxnI8pzb9QCJZg7DJcOAKhzkeSYxfpuov7ASP
         VmnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216871; x=1798821671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UD+OXEyrexOAkpKb9h20PQfSoR5lHFEBfYpCo4VTWLg=;
        b=WIF/Jm3/uB5eUsazkm8Phmhd8PnfWXe7cbzU583UoSBjiAgMrQwsv4Sk33qYlzRZlx
         0cxvPyvOkakHMfOZ4+pJCSwiGbnhywch/8rA+9JP3x6DXyPSvgIMugHb4M/rj6K6hTEq
         2ue8LrfthP+l35IWFKM0Bpaaw8jrMZ6ZzNdHTD6r6YvwcGM0e4x3iv2MO91Dga/Olfzz
         h67v7RtZu/e28/4RF2XSFDYLFJH4xbLvl+sbPq6z+60xLeE2NuSh1fL50yefEDiASulq
         XwYb6ofWZ37Fcb09wQQa4eQFEdWPNGbP5r816JmeC5Pm7J+fAXKylbPY0JShpSvR01mF
         +G2A==
X-Forwarded-Encrypted: i=1; AL+hErGIsYckPcv3WsB52iuZD3hFMaBnNsOy2ojrF6Um739732hpqG/dlaCl+UzmytDjhUaDs/p9Lyh4JWMs5/IpAET87w==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8vpWyQvdLEu6zTYA2Va0ESSa+JgurNu8mwMbWI1TeJGbRx6o7
	2aWWROJCVqTsuFrpPC8wjeWVOoT+bSYvuSkrwsphBETXghmEqXyem3QO
X-Gm-Gg: AZFdTZfNLShvIielOP+ID7DUs8GHdVJ73IENCV7kAHUw3US3sfYzmuG4vn4h+LSVLba
	nF32h/SZzE+2W95N9wP9ENrWcBD0WB+dD+xtyqptu226y5zCabpxtqEzPXm0P9e34MUeqvVpzHJ
	Dx2ATObS963+dIfPSWLxjaB0LnJSnRq62AHvdOzdZZ4HvIq5zj2AK/452TF2T1BrVKkr0KP/cGF
	vNhvG1XEDjZ6uKLxqSv1HMkAamJQxq6mqgPdohKDmIZGLckk2CDc6qMQFe1Tqc9mVHreyApwC9w
	r1lTi30q9LtgInKUc2780R9F7KbcioWvhrsZR+WO8j/NZHGQ3z6O+9vEiovmfSyrY0LWwrlY6qZ
	y969YhwhZ8P1ViwohmI0g5Hl+DrGQiVN6yTe5BID3LvTymS0hni1QASLbkoC52wxi/8LA7+yxHj
	a4iNgTV/ShT/nKudfpxg9ocuJ9hFUrFi/FChum+6RvXg6JnEWCjIyFsW8NemcmJuu30SYnHQCbJ
	W2E9aMaYEOa9VyvwLRsQu/1jOvJKXOAi010Qk1iAjIze3LuLXyLq05yGHNofTvE3x62PN2XtCRs
	HYf573pUlQ6a07uk4zNeRVaZmhuNw2F6grmsd8RUOH4vLQ82cprvJ69QLDg=
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr217036415e9.8.1798216870764;
        Fri, 25 Dec 2026 08:41:10 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm256423005e9.0.2026.12.25.08.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:41:09 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org,
	inki.dae@samsung.com,
	lyude.paul@maintainer.cc
Cc: nouveau@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	mail@taterr.org
Subject: [PATCH 1/2] drm/exynos: Replace create_singlethread_workqueue with alloc_ordered_workqueue
Date: Fri, 25 Dec 2026 18:40:02 +0200
Message-ID: <20261225164003.53845-2-mail@taterr.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225164003.53845-1-mail@taterr.org>
References: <20261225164003.53845-1-mail@taterr.org>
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

create_singlethread_workqueue() is deprecated. Replace it with

alloc_ordered_workqueue().

The g2d workqueue processes 2D command buffers submitted via

userspace ioctls. It is not part of the memory reclaim path,

so it does not require a rescuer thread. Use flags=0.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..6bbd4b4743a1 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1464,7 +1464,7 @@ static int g2d_probe(struct platform_device *pdev)
 
 	g2d->dev = dev;
 
-	g2d->g2d_workq = create_singlethread_workqueue("g2d");
+	g2d->g2d_workq = alloc_ordered_workqueue("g2d", 0);
 	if (!g2d->g2d_workq) {
 		dev_err(dev, "failed to create workqueue\n");
 		ret = -EINVAL;
-- 
2.56.1

