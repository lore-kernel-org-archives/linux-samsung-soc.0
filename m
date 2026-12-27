Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367111;
	b=UZONJr5Y0g4ctnTo7ZVuQeXykVHjJQ6gCDlOa7YBTCb4cCRbN9EZ985WDhSdm8iy3pH4
	 e3+QolAR9TNWgI/u+IwLGCWvGjfNxxrj8QqcAGb3lIwGegC0dD48WBcqgzJdSdRi8NI4h
	 Hx/jSuX6eqp7CwmPimzxeqslqCU50Nyvn5lObN6bZpYe7bawAx/Mt+Wg2VcZGLegiiiC2
	 tgZ5++mIqcl4lzkKoauH+oEcYGqQmkEYQ3zmCQwSdPHDl88bXXuqdFPmjb/ynftaHglnR
	 39GY02T/wC9GBP8FHR8hGJvKmt2do0KQy6xRnf4f3+4p6GH9INQXOrp6vrEWKIKiUYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OvcBiw+T7s2q+DzoDf1MoFLNF9hKlVze+5cKUbUVv7s=;
	b=N7eVWqslrCaEo0t8d/Rl75oakgqmsrJ4oxSyGOX/oiPYN3L8sm5Ygtjvp6uVzlpLl8lH
	 TXjuwsFPw3w5UguzuqJN1J2QFdSaWxMS6WYvgZc8TI9C1Eu2LNI0pTrlGmlU3oTqv76Fh
	 Bgp5fWecbrqnvlXQgCTcuwB+U28TuJnZJGgvxLa5xKtyLENRFHCdanGc6BAjqWPGsxcqk
	 WC6c2MGTokX1c11fwuHJ9N6Fowh6ls6iwFwRNEPB+ISPdtPbbFKXkWej5lI93K0TwasRm
	 08X7ypg3iuhONie9+Jz+APMcjBOlWJS6KpXXl8tuq8GcrtyklmrBBadgOnyJxY2FMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sn+CuCve;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACA8606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 10:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ACA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sn+CuCve
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so26576165e9.3
        for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 02:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367110; x=1798971910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvcBiw+T7s2q+DzoDf1MoFLNF9hKlVze+5cKUbUVv7s=;
        b=sn+CuCveyw7Epj0mF0J1Fb5SZeJ74loNzdhRMu1yh4phae4+mfanzSqU3NcaJFTW8E
         8R8BS0NOy3l+99tqIUAmEs60lVI8yvkzhbrmkT0HSPlauKZJ80/CjwpHIslptgTP19JJ
         HgE5zYcE2mYbyjiqUzAFcNAfdw0hIWL1yV4U8FdS6jI8XuxnE2NL/PvrUQv+bjA8Ozj3
         Bl4OigZZn296s4D2YrsdWoHsyI8GGbwDdppBwty/3USZBIqL3M51UASLO8OOQkR06j5X
         OXhBOevDgW8GEva1atvtdScGWm6m+WHZcodlQdYfBBCdxP7I7/cRxZMxywP/wFKRh5of
         xWrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367110; x=1798971910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvcBiw+T7s2q+DzoDf1MoFLNF9hKlVze+5cKUbUVv7s=;
        b=Jd5Bem7PlpHLVIzoguhajeiyH3tDgM5H2swYXux1cvLVwxLQBz4C4FCnrayQA5JjL6
         RuA9imA4B9XBbcWiIcxEi4fhLkGL7Z4/1GKZruDYPNiOcLeQspT7KflkaDZQS0n/JjC0
         /AN6Aqy/SEmHlxiyaEU0L50MalszKNj91qr1JkQKBlyYsrXTxAvgJQ4HDxEIhB9vPE2F
         uGIvQKo9M/83MCBVLQ9Kl0SJsHCG+4VA731kygv9jq6IgSXiOcmHMiHlclTkGaEWQYL8
         LYIxj5TExSZVCTaUYcHs7Ue+fkCRssXSnmIXjTfQBRHlBUT/sMPthMd9xbZd3ycwk6Ni
         V69Q==
X-Forwarded-Encrypted: i=1; AL+hErGvE4Q/ryppBYoxOJ5bcD1mh9P3zIpCsq+U6lITtOmFcWywHc9gYEJ8OUelBcV/0LajFvbojusybPqXtqqnL61pUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5YDzDNfwVBSsoV50CQDcTGSBx+agEy7UtR1OoVQIUl+RI/UM8
	9AsxsVT90EWvmYyDXy32RkyYT1tMe1OdqXw/HEq7zo+9kGkLvULY83kk
X-Gm-Gg: AZFdTZeoKJYHyIBL6IHvKdarEYtLy5X7wTucAiG2g6O1hDath2J2t1JwGzBxR/97wH3
	JN9UA0E5i+SXXDMEv74dJE9FB3njbLY0bSbsxZX2MAQXuMaC/iovZmZkbzRLLxNqKvw01d+aiU8
	gAALUjY2Uzd1OEdNAFq/3Vd1UzqIFA3JTaj99CtD19Uk76hPqL2LkXKRGYNW5z2+Vlb0GpLTa/E
	lAJxU+khkgOHxLYlJ4pZoCE35j1663ymoTj5z5OUZbCRpfD26OlCY8OFdFgoYkmMDuwpyByKKsm
	AAIzi0dvE+53aTWL2G/K6rGR1fwnuMfWDFUXUzNlPoZh32R74mdsxVYbBuH22Q6Rk+H0vUFC6oZ
	FaKrEJIQjbqYvvbTN1qp2eOnAT8dCR3y8S2uLKDTcU5UP6nbZ0DJNviSMrk+Orm+ZxFezLvvP5S
	TMLbcbum/rtFTswtwxA5M1vTGzBnXNIqoDk8En7AD48FK3VIb5oIKniMj55uhec6Cnz7ZUzd89+
	H2qwSSzW28CkM3wMQgHvjTIP85vxGdQ3i+NpHEsCLKMxofsl85SqmeHsaIW8F5GvOihahWYJGaN
	t74lvGjiN9CrV/rv2Z27Pzt7Pmd3mMoeHoc6lg==
X-Received: by 2002:a05:600c:c4a7:b0:4bd:b54d:318e with SMTP id 5b1f17b1804b1-4bdcf8d71c0mr268056925e9.21.1798367109758;
        Sun, 27 Dec 2026 02:25:09 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm632685115e9.5.2026.12.27.02.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:25:09 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Cc: mail@taterr.org
Subject: [PATCH v2 2/2] drm/exynos: g2d: Replace create_singlethread_workqueue with alloc_ordered_workqueue
Date: Sun, 27 Dec 2026 12:24:54 +0200
Message-ID: <20261227102456.7865-3-mail@taterr.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227102456.7865-1-mail@taterr.org>
References: <20261227102456.7865-1-mail@taterr.org>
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
alloc_ordered_workqueue() in g2d_probe().

create_singlethread_workqueue() passes WQ_MEM_RECLAIM; preserve it so
this remains a pure API conversion.

No functional change intended.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..a470ee58fead 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1464,7 +1464,7 @@ static int g2d_probe(struct platform_device *pdev)
 
 	g2d->dev = dev;
 
-	g2d->g2d_workq = create_singlethread_workqueue("g2d");
+	g2d->g2d_workq = alloc_ordered_workqueue("g2d", WQ_MEM_RECLAIM);
 	if (!g2d->g2d_workq) {
 		dev_err(dev, "failed to create workqueue\n");
 		ret = -EINVAL;
-- 
2.98.0

