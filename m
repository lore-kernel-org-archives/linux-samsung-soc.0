Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749126;
	b=GD3OsX1AGxVolNGzGixUImLz+1t+QwsWjpENSb+dsF4PeIgJaiRBF93X0zJESXYioXtj
	 kjVmmArKKZrrPGj20Nj8MW8ifZFySWRRtbF8pmOIrME9Y5MZ/FUSadxjLmZXe0tdGWEC2
	 k9iy3dvGdBNqbeFO5tqX9KiglCtac/LI0GU9FZkYbrE6zRyLbjgoawDMkt9X5EqkVi9ZT
	 G9nAjCatumS1jaCH9AySyigrFy9lDZtSq0t0vnmDHKqj81/b3VyXGDy4f4EhR/pvAwahC
	 aa70FpyrVKcOUkUfiHNyqxHqrUFnI6L/3iQoCKJow4gcKbO4LYVAGfXZPQtL8DUz4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
	b=Zn625CZVTn7EBDV+b3rzbVUFJJyZsjukZkqlwdfF9VI3MGmMnj2hOIspnAAI9ejppzIE
	 aA/jMkRye4Zm9Lze4xttyyReK6NTfNV+ABusSKE0PH+cCDJUu16CMzZwcTAQYs8EwWw09
	 G1a4xp1ghJlzgQc1pMUKDx2yhBWSCDxXdm7p+q+FjuuUANgNouVxT1tR74qJNmHVsW77/
	 eqIKHlHxDZ8cW1HcS47C54D8VgZQy5gbyn2GpH3nSN6S4L6EFTZPZ9L32mjTvL4sM0ILf
	 mj9mo6HFSP8h7DIG51qzBc/kA6qbBSl2fBU36xMu0+T7Rty4PMYcfzAOhaSCSWhDPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwKBI3U4;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482CD606A683
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 20:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482CD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwKBI3U4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so11131943eec.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 12:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749125; x=1799353925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
        b=zwKBI3U4klBGUILrbLBrtFLcZCSEOfiDqe2pRfsi1zdNVJSJwRVmHm0jFgmhuPn0oe
         wR9OKvGuYEorckLjkZhHq7DKwGibYawnDieHHb/q0sSitV7aPT9N1wGYoSxZ6Q3aPf9M
         3+8mN23LR147mebIf07Gugl0BxnDRFU4tzxYcUE416Ek85zvJLcY3+C1n/FRtBnRwoUa
         i94jFrUhbaypC0l+Nkmnek+nfFyPZRyVBQrqtUzV8hxUqHVV/iIF9s2MqT0i9oNjaILy
         CLz4G/Epdizj0cYMdiDZylgHumh+mvFW363VZ5jkldBcbTgQKLsm5blHFvLZq5ehDgJR
         H+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749125; x=1799353925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
        b=lDWIIw/MieKKWOKRf0jCnjtKlpucSl/Q3WDL7hjLFC+mxpQChgmSscHt6ZaZjdBLd/
         UAGKK8xoTLFBbxPa5lDeAHlltMM/ThBY1hkXhYT62z7+fb+n9FsVyJ1iNgVfY5SMJ/Cv
         9zxGGZ7k1W/sGZ1CNpYV9ErdiLs8pEyF3mfVwVJziIU56ZAeOi6Xgh/eid9fYrF5Bszu
         2QwfMW+3wbWldNZUSF0dFS6H3d0jyzSAvMZPVPxu6TFuk8dSI9WSOs72bXhHBdtBxOy3
         z8LG9Nww20skltaW4iITixBfcD5WludIVbsb/cYyJWSsQ3LBHHzmff6bnstPtsWVufm7
         MfEw==
X-Forwarded-Encrypted: i=1; AL+hErG9ZEi2wvhZ7z5kN1URBSTRYRJkqo8q0jxJ2AUCq4J+ywT7AXc+ShqTaWKaAzSNk67LTb/Ps3YzAxWX3WcbP5F2Eg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGuZxvQW5XfyceL3EojqzJI8rZm8ZUh3JBBjpBPrIPYongA3PYV
	u0POv9jrkplSud6kZZr8tjupZqYsd7xc6GYFkpIBRkvtp3+q5HTf6bor
X-Gm-Gg: AZFdTZcC6vs2xsu3IH0G7XZ+xBm5QznB5vTOwzL1vAJVmgku0ca+OGByb8fuVLlPz8c
	EcVoPvJkmczvyXqqWxWt8iHEV3rjRRPQnLG7y13HZmzgwMZu73VNyrMY9G8HLlILhADIfBMLi67
	3k9b4baeKjWoqM7/OB+8FYjTEHcN07AF1jND0FyHqquxi7Y1M8apTdWi15XzEPYnjOkgzbjdiyf
	ynim642C1xgC8ho+19P93dZHXrSdYSW2+l010EQsYX6CQkpt3jxq5KOBm31mtatwLXNW+PQXIeP
	UHbKNXPyFeMyWQLP5fW8DMe4ekiM2tI8FZGzVSQ1s20tBvIMjxK4DGbeb0JRoid7Qsb6cvQSQxZ
	MeKUIPKKmTWq9EftpWyiINhHWmCJAPDKxUaFYrnjsG6mbTWPw7/dih1zFBWr2LcXWo2IhdSYULz
	lp2zmmAYiaArBmZquKRz3lktEMriJ7yYJQBnspGpNQ9PhcEHfQf99nnyKwbBwiioyXJq4zqONUD
	gEvppH2ri4VNC1GZ8s5AGMWzqkQCyQM19BN/RmUJk3Q8BpyLOYg+C6kgKl3bXgU2UsQgq36wK71
	1T3uD4VXBDEEXMVRiqVYlyYknR5j+BMthQDz6G3I1g346V6W60g82mEE
X-Received: by 2002:a05:7300:7312:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38b182e1c5fmr41968985eec.19.1798749125327;
        Thu, 31 Dec 2026 12:32:05 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm60555160eec.21.2026.12.31.12.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:32:04 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: clear runqueue_node after G2D wait timeout
Date: Fri,  1 Jan 2027 04:31:58 +0800
Message-ID: <20261231203158.3229135-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When g2d_wait_finish() times out it resets the engine, completes the
runqueue node and, for async jobs, frees it with g2d_free_runqueue_node().
g2d->runqueue_node still points to the freed node, so a later
g2d_runqueue_worker() completes and frees it again.

Clear g2d->runqueue_node before completing/freeing the timed-out node.

Fixes: 134a0fe98471 ("drm/exynos: g2d: wait for engine to finish")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a4..5dde591 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1004,6 +1004,7 @@ static void g2d_wait_finish(struct g2d_data *g2d, struct drm_file *file)
 
 	dev_err(dev, "wait timed out, resetting engine...\n");
 	g2d_hw_reset(g2d);
+	g2d->runqueue_node = NULL;
 
 	/*
 	 * After the hardware reset of the engine we are going to loose
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

