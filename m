Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971264;
	b=r3pItK6B2j+2ZNgrYedb4o1UJVmOgeuU1Gccakl22wwNVA0FA0fXOPWW23QcEG8xM/Sg
	 NGD9gGzTB+meEm7rMt4ros7oX01KW2Q8bQa4XC3IOVzsgi2/0MJLDxLNCg8T1rSn9QqF5
	 qeuwAJEqluBqFkVefUIjBc44nbbS2mcbo6jX0jgYqmC3CN19BVPj5ziJZuef/YFTGSO6E
	 hQWkPW8R/+9NYbB3UUMh1g6/tlA+HFshkEOtx4TuiNdQm/ip+qDtPea5Mu590IuNuatKk
	 92Y+zkqGgvbobbv1qFVN3ntDFesmYYUtT3YNJEHgZoSPYy4UI64NrNT/ge7UxCuINOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971264;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NsWPSyximA5hPh/1PAK0f/Rhnv9VhKgWU786gZ/lyn0=;
	b=fXmPR1nXi0NOEf8Fc9BEISrRYwvfmZRr0tm5Mce00awaF04yW1anjWfQ6Yv726uMO/07
	 rtXnt2wcFmMav0lYoWBGz/kPVL+sOsqEZCcD1kap4Yp3f6VyyH/NYRXW+U2jIRC3guLV9
	 6vqnJxU5F52kbWXZY5eL4nK/xtcxoQAUXMf6dMi2xq8sAg3d9PVoDHQUARfo/YGeyi4Um
	 SFlSNa6wQRXmmwpg3kgWoJ+4bcDpfvSUMbglHtoTpGStO7SW+F256M57f7nnW5+1GvmCP
	 AUCWPrD2jd/AhpeKhVbqNqW7euGUNkXrt7UKmSmXriXxaYbXGA/6vGOSEVaQxmDfoBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Njx7K309;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBBE606A31C;
	Sun, 29 Nov 2026 16:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBBE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Njx7K309
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795971257; bh=NsWPSyximA5hPh/1PAK0f/Rhnv9VhKgWU786gZ/lyn0=;
	h=From:To:Cc:Subject:Date;
	b=Njx7K309x/Ze6CPzSZh7STciN5F+/izxMJSTtWC+zcG7RfRfKPpQQRqsFeIuK8DSL
	 V5drCyDjiDp+dHhJjUgTZS26z6b9J7imlUQcWgoxuTMvWup5iFJ9P8pIQwBFLu+i9K
	 4kEGJkpWnOpiERtIvqXtoy7VSkc1AhrM1BSTGJF8=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id D8E0BE01; Mon, 30 Nov 2026 00:54:14 +0800
X-QQ-mid: xmsmtpt1795971254tao8uylbm
Message-ID: <tencent_3AEB0A8D1E5C4AA6AE465EFAB4B504E4D606@qq.com>
X-QQ-XMAILINFO: NwU6Bou9okj/AYpTlHlXdKxG6opftH1pyT+tTEaMKd28nKOl6JM3EZvXKOYKle
	 Gg7eGHbdCVvbw/8XuOGbMmwpyMoBRMtSKeLcsmrl+4c9ojlEzLtD3Li9RM8/1yCZknhhQkZhi/HL
	 QlHD1vGEieySj5hljkfw2n+2+02yQ9KNcCkTXgCu/N4NjfzFWqe1fU0apNt5fxjbAB8F945PXa2r
	 UeKRW2s26rTiPFF7adslTaHfOmIeyBRMTHmKsbyYMQS1vQYmqKzr3C5DOZJtAYAbicaGQk3gS9SW
	 8qm479JKNOjJcXFiS7Sho3rNX4NxTFmnbAezdm071hY/N7TVz1I5f+aSwZC+U833A+2Yw5tF+IsF
	 Z2T9+xFseyMdhPyMqBU8tS4HDxr2LMUwrDgGDXWbKDmJGLKQiPOhiZACZ6FHC7osVomcInY9jnAa
	 Fc2UBDDEURfOk/G2eU1qgbJ1WsImMwD6rVe3teZEQT7mhxk9+l88xCngqCNI3ZQV5+zvEaFgzdXE
	 BBr7IR1Z0mkK6WrgAfV5UfvHlRMLQiErhKGW1jMTgYiQZ/OZaGmXlU3j2e+WrPx7tQuWkClRsNCS
	 3V+RKdEvgmpB596siO0oXH4Lt7Tlaw4y74GCsLwZ+2908YH4mfXZy8y/ETzh9rJUeK59WKOZgI/z
	 oMaAfQoOkph11S43m9x4IapWOI0XAVStQCesrE+4W3tIXJ3Lo9j/bpJuNnf8PG4ziE0rIDnX0YPu
	 Ax8CK2MOTy0krzQgAkYfTw4eW2/k7QdyLqRLpB3XarSHb3XkBMXJzW3K2GKrYQPV2wd3nWZL/rlH
	 J3ji0xixVm5Pg8K/s7K7PfOM4SxvbvqDs0yXBJYCqe41urGXr4jJJ/g4AL+3OftbsAhpHUHCN507
	 DL4cTNRsEhPQSrJn7tundGa19mhbWndbc/Zl/ooG97VAfAtTZfZUxNCd4pztwvctjvbYmNEkA5Vp
	 v+rWc0h7Fi/oOdVzmt4h9EqyZ9iQyvgPkkoHlj8o1h9b9CLC18FQroL3hpCkR+JkDbPgFBeak/SQ
	 3rGEGVPUaCSCdygHHw9CdID33SVdMCZgxM9Yk98if5L8TEEpdGCrGxlzvufEDf3JKFrlVHZw==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lin Huiyi <xinghui79@qq.com>
To: s.nawrocki@samsung.com
Cc: mchehab@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: exynos4-is: fimc: Fix reading uninitialized plane sizes
Date: Mon, 30 Nov 2026 00:54:08 +0800
X-OQ-MSGID: <20261129165408.772872-1-xinghui79@qq.com>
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

fimc_get_sensor_frame_desc() pre-fills the media bus frame descriptor
entries from plane_fmt[].sizeimage before invoking the sensor subdev
operation. The only call site that sets the frame description
(__video_try_or_set_format(), try=true) passes a properly initialized
array, but fimc_pipeline_validate() passes a plain uninitialized stack
array and only wants to query the sensor with get_frame_desc(). The
pre-fill thus reads uninitialized stack memory and passes it to the
sensor driver.

Only fill the descriptor entries when the caller is going to set the
frame description.

Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 .../media/platform/samsung/exynos4-is/fimc-capture.c   | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos4-is/fimc-capture.c b/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
index 8d7e7b1905..ecfff86f9c 100644
--- a/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
+++ b/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
@@ -858,8 +858,14 @@ static int fimc_get_sensor_frame_desc(struct v4l2_subdev *sensor,
 	int i, ret;
 	int pad;
 
-	for (i = 0; i < num_planes; i++)
-		fd.entry[i].length = plane_fmt[i].sizeimage;
+	/*
+	 * Pre-fill the frame descriptor with the caller provided plane
+	 * sizes. Callers which only query the sensor pass an uninitialized
+	 * array here, so only do this when setting the frame description.
+	 */
+	if (try)
+		for (i = 0; i < num_planes; i++)
+			fd.entry[i].length = plane_fmt[i].sizeimage;
 
 	pad = sensor->entity.num_pads - 1;
 	if (try)
-- 
2.56.1

