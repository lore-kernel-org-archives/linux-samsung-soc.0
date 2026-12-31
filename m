Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749075;
	b=und5ZjKr6wydyMNGxQFXHfg4dYi96f/hLwiM1/bxm/BQk8VVwI1QAaISP6OBbpADbmeC
	 KDaNmGEejrsD6jJSjuz6l+xkyxr42ac0fs+bbc+nqFzGqMR4LV+lMLHfdAoS1VqzwAolk
	 fQdFbwGvrGdPGvJdp8WDXGj39dfZufkI0v4Z5gjVwX3iLX9mnZx2sXZjNHhn4vOE7zvBH
	 f+vWt769jebjTh7rxi21Yyw0JrmY4OkLSAXiyD1HI9tosVgyBIo9yICciH2QZA/lDRbnX
	 cNnx98HMAlADJRT/o1yxLeOBi9LI2rvshz0Me+LbDXehTkjy3TsrmOaQfMqicLbIG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
	b=UoG5z0BvVqKdKyNovUMpjzGFslIi5kG/+Jt14q2fR2WD3TwYfQ9imHJFuKS28BD5J+Vx
	 N2ChFbG6sGPO8lF2LSxSe3tT7nrWG4aW3i9vvqiQfpj5mVOrCtd8yy7zv3O17J2kgwIlm
	 ClS6anOx4gae8sI1/eK/VsO8VWmeUPxOykfC/hcGJvojIKbIlg8qORM2b5HeTZ3oYCdU2
	 qnbQs38pVXFnAWjN/YvKJ1KqJd3ts7lDM2TtnXaxKeAfmhs2d/RyGdwgxnDZ6gcxlFMTY
	 Qcc+rUMS30KEDAWMI2Dfo5dqhZcfFRNGY9oudyfjdKSVjGu8e5GwF6Hd0Rxni0yGBMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekUKoJBd;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB323606A683
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 20:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB323606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekUKoJBd
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1d46385cc95so5895103c88.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 12:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749074; x=1799353874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
        b=ekUKoJBdWP06cfL8FOlBSo9EhnIQxALdUJCR1sGmVSO+zjK3YaFpliFDJnKj4BJ+mi
         yxZoRXcu+wgeELdtkXQBrAF6Ixwktfep3wcyNL23rY7yUm2T6UELZikXV1BTs6aqi8LZ
         Jf/5wGLbY8uIw9P6QdcpsQKBXfyGWrm6wzBeL7YySEjutoDOwzG0khqzeQ41fCnwW7SC
         ihoFIJ5oF/m9vHVa7frR5k/6Px3ejNJI12xZYFXUD4BCK11wnmNjak0hddHweaC5viv5
         Bwd6pqZYXcsKS0Het2uBpLFw6VgFgOjjHcbJOaYoPZPKU/udE1tCvBT7d+DwZXSVPM9L
         DaMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749074; x=1799353874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
        b=2Rneu7yaiImovEcn/n6Gwyyk0ZBx3LAQsMZACRD2G+8o79SO5u8Q5Pg1jhOkpB4O2W
         XG2yldEzbbLtQ+mi8naW6CobNJkPeKDqD3fyAoPyPB2ruBRnQ1nz4BikA9x4b4cE7/7I
         h/Ro6voV1zXYyIFarR53knjEdNMPlugsjLRopsAk60oL+MXrxJL3Q6vdrNb5ddcvud2E
         aHMoAMW4mBTgDB/mVD1AkeYOl+I/3tdF7BcgEOyEOMD3WyHFoWpUS83Y5e6xsUUvJImI
         u/m9/QQZmowtMx+2LeniwcQjSHHbpZYlMMdNlMYLNipe4NL0qaUSoUnxokb09nso2Tug
         crHw==
X-Forwarded-Encrypted: i=1; AL+hErEnSB+YUgGdE/uoS+eC9cvBAe5y7208zYI7NKYWJfQfGsn8cULRXifTaCl+mSsZHcnwudsi+Cs/3MlvD9RJDVtI6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtM/fELH6r+ILaJvMR0GMyh9ajyjajo0GqSPoIjHgga9Ryfgj5
	aAjUes13PYL2+fv00q3aRhi1hTeccVNvlbY5SF58mSrg/CPmPfSncvZU
X-Gm-Gg: AZFdTZd2WYkYQ/OQYcm0XnSWInN5jaHquMrdoUbagdFo8quBMjXvwzTUX4MMUx+W4t7
	PRcYYQYdxZd/bSIGJdst1OLHkVPPT8/rrgxBGnexpdE4zF7DIN8UkYhvo+9hHYISpT02Pub8hig
	ns+knsRQ1EfmIX8FbYRANZPFJvjx2d1X+xU37LsAs8240uM3mfuHkyp5UA0tmKLDe95P9dfkL3l
	WizXGO+awXeJQEn43usRczPn4QOpxBkec8XSv18Pdt3WV8WdOLMRAEpOthKhT3AAOUiLQRD4l6V
	LcYT7a4sd6tBuHk56xuGQC1c+JZS+ldKmaT0k5SPb+BhRqmyc0g8i/hdYxh93VdtBU9WpP+toAk
	q3hrSb/VAugCFnSUnSnV9WyGZyb47vskHN1iL8jJyYlPT3/u181RZ3w9cwMnRcrers3yYyGzLUa
	kwf/0Nvuoir7NDEp381/YMG4dZfwZUGw+PaxaQUB0Kg2Itl4UtqQ6JuTW/sADats9FYPahmLxJy
	6J3K25QeYo1866TAdNP72U5aflEmLOLI8UNlIULLx/hI7gcvr8rSJFKHLdh6rdiACHpX4dl36FD
	56HfTajfuPyRaCJqM3urboNuiMAL50jzSGI=
X-Received: by 2002:a05:701a:cbe2:10b0:144:fdf0:9d91 with SMTP id a92af1059eb24-1c9b8c27c9bmr28893673c88.24.1798749073977;
        Thu, 31 Dec 2026 12:31:13 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm106770349c88.15.2026.12.31.12.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:13 -0800 (PST)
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
Subject: [PATCH] drm/exynos: hdmi: free the IRQ before cancelling hotplug_work
Date: Fri,  1 Jan 2027 04:31:07 +0800
Message-ID: <20261231203107.3228185-1-0xbeac@gmail.com>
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

hdmi_remove() cancels hotplug_work but leaves the devm HPD IRQ
registered until devres teardown.  The IRQ handler can requeue
hotplug_work after the cancellation, so the delayed work runs after the
hdmi_context has been freed.

Free the IRQ before cancelling hotplug_work.

Fixes: 724fd140d568 ("drm/exynos: Debounce HDMI hotplug interrupts")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index 4cf92f2..70a4f2e 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -2091,6 +2091,8 @@ static void hdmi_remove(struct platform_device *pdev)
 {
 	struct hdmi_context *hdata = platform_get_drvdata(pdev);
 
+	if (hdata->irq > 0)
+		devm_free_irq(&pdev->dev, hdata->irq, hdata);
 	cancel_delayed_work_sync(&hdata->hotplug_work);
 
 	component_del(&pdev->dev, &hdmi_component_ops);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

