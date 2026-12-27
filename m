Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367303;
	b=U9rmv7PM+H+QP9sYq3bQ1hl97icAr9tkafuJc+Sh18tR6j/Aff2ugjqswju/rQJABJlg
	 hBEpQ0PV7CWA/ETBxkvEZQJebUdJe2bST+N8fPz32P295K8T7AZwLqCl/Ay8xr+eVUCIU
	 P5HS3kWM/2pqgJDKnBhMNGAVwbGL5NMtBuguow76OL2st6EeDWwCcPPmjXnXC6g2G0I3D
	 LIH5XG3YTlTdwAzRCBmIn2sDoDQpiZgL7Dtxlpn+6Xos91YfGX/kWXHB/VrOda0rcHGp1
	 DWTC41R5KHHseVf1JL+j+pp367m9AkE0SiUzJoAroMSdfZm3OoDC36Z07Fy+pi5UE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ltU3xWVfw/bu9TflfjIwX1uKMXtmDnEbYB6UItBikYI=;
	b=y3DdIb0dfD1nnw1dhyYtO3xjAYXwA1vC+Kw6pKFMHlxhSuH383IQBU9xKOUaVcSLXhBI
	 fh0dkh424KNOTiG0Xu3dqYeikVBBXeJ3GgpE8SGf2SOaOYp/gtsJPuns1qy/S/v/q5XoL
	 ZC/0EOwTCmyaUFkAYnGdAAyYWFoWRRV7u9WS3NYEdgeMRQ1FbeRrJV4z4PVIL8YIFJ1F7
	 aLGgSMTPiy/+/WUSiirVwfEgroCWH4KpGIvCMeiFbcPU5+93KQJCN3pAt3s1na7crSHm0
	 5XLvSLrdxVJ1PFfPjsp5tCvb3neONebEXisbm1QP+3utAJGrS5GTp07E3UKIKmhb/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pb/eog6N";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFE1606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 10:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDFE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb/eog6N
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2505536f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 02:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367301; x=1798972101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ltU3xWVfw/bu9TflfjIwX1uKMXtmDnEbYB6UItBikYI=;
        b=pb/eog6N6EbA6b1kIoQiRGnBJugbz/ZU/0OuFkx1J0lqKOt3AR6wMYZCckb0FgU2Pn
         zkenomi6+8p0pniAYxGyoUSbwfkghi65cyNTHK96QbumE5dXwKbIEOkfO4r27Xp7Repr
         diHvXCtD8/iRiPI1fwsgWBDwgx9RzU9XDbdgeKtr5PHSpoT80mo1vpEvWw2UQFVb26M+
         N1spR+BNDf0+4IreVGmY+l6WGOt9vWh+nIkm4Htpsfidg4w6o+LHdHuF6fhQRfk7Wsa2
         Ydq6WdhivvTgPJEverDbYqnnQQXRZKqrX3R2fQSDZzTfWVcCNvAdYqJEkBxJQKpjqZ1s
         8oHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367301; x=1798972101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ltU3xWVfw/bu9TflfjIwX1uKMXtmDnEbYB6UItBikYI=;
        b=nSOtmd0c1hVfdRBv7NwUhX3ZZf0LscInffEzB2RvaOip8D6lFuf4eeDdP+GKbN9DiI
         P+t2TnZdiexk3DQBrxRg/l7YClB1cspG2DtslkZ23zrzp04i9r9JhM0N+ZGjuI5z+nzY
         Lv58X8BfqbOeriT/ykYdnkprsigqW/2MiedVzGqKMoKQxnE6UO0iuzM/WHBEx6Rn+Om+
         Mw7maDWTCVVygc8ebHHIIV3y2DYam620lwo65ZgtmIbzgS4zmrGxS+5Sxn6zqIpYCa+Y
         pRPZlFt0axdTPj7vb8nYGZzDnLtvgosb1L16M1t1Q/lSA1gio1hyvcmbxvWdaWStnqtI
         H2Sw==
X-Forwarded-Encrypted: i=1; AL+hErGxWVDL5jo5HvttEIeYvWOySKexHg4a9uyJ4zvLgA7Un+gK6W+GnKZkoAtTlhXWHLmuCU1aPx5BV8ZAyHtmNbkGmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIpY+cQsPEIrk8xOSDkDk3XTxcZFQcMOBVD8sewyv5XPcaaTB9
	n7DuKXkBO+cx24bwfF54t/iaTheZ7/m3Ggymf9y5IdEvUjI8FvqKt18S
X-Gm-Gg: AZFdTZcfnjbW78xQ6E1HTqQ4ymYmJ0uiO1a4//VjOj+pQATrS8wLr6hztyU7HyBEf0/
	I7rtrQlxfScmSMuw15rXg/0NkgKV1hPMRPFNtxDwfT5A4f0GVADKicHmEHJ5yXyMKY/o1difYn9
	wPYsA9KIhGbGVGic8ER9ifODau8XLPOh8OpRHGCHEHW4Yti12/idI51YIVn7WWuZ9y94g4WJcTl
	e8S9GkwIUZryE3CuOZsK+kxP72CmZcCX3Jp2grffyMBR22Ah8CgMjKoaHSQcbhcd8lyw+BlhZRK
	+/pXKbWcwG2gXVCdsrt04gbolp1EeNGYoQ6lLzbiSCG86bjODl0wcSrWthxbxjjGwfgQrlAgz6n
	bstbb4tKGiQUt9at51L/AzJupoW7wdG90BLw0GD8oZA/ILqyTeegP0X0qlXj0hCQygCyNzHxRK9
	fjf5KxbFC6RDWg1YsR7UenYv9UrxQHpkUGW9fFcKFLFFWU9rWGIMNWRX+6TkcADyGbiUBkhbUaB
	0wujQOS58VaarIBd4/vOka2l9ybLKurnmBwoaQqlHRkCgdGXQK5hs50dRQLKdBms8tyMdRfh9f5
	l3hCtfoWNPcfwIaLWmROrtno0xqiSp9SzcVceQ==
X-Received: by 2002:a05:6000:24ca:b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4effe7bd1edmr25283252f8f.41.1798367301100;
        Sun, 27 Dec 2026 02:28:21 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm54379273f8f.40.2026.12.27.02.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:28:20 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	Inki Dae <inki.dae@samsung.com>
Cc: nouveau@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	mail@taterr.org
Subject: [PATCH v2 0/2] drm: Replace deprecated create_singlethread_workqueue
Date: Sun, 27 Dec 2026 12:28:05 +0200
Message-ID: <20261227102805.8134-1-mail@taterr.org>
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

v2:
- Preserve WQ_MEM_RECLAIM in both drivers. create_singlethread_workqueue()
  passes it, so dropping it was a behavioural change, not a conversion.
  Sashiko review flagged the nouveau case: disp->super.wq is on the modeset
  fence path and removing the rescuer risks deadlock under memory pressure.
- Correct the nouveau commit message: disp->super.wq runs modeset supervisor
  handlers, not hotplug (hotplug uses drm->hpd_work).

No functional change intended in either patch.

George Karagounis (2):
  drm/nouveau: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue
  drm/exynos: g2d: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue

 drivers/gpu/drm/exynos/exynos_drm_g2d.c         | 2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

-- 
2.98.0

