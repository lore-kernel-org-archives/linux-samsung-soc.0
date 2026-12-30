Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647431;
	b=XmrgQn651NYt8jUrC2VKABWdN4T7m19+VFPTl8gK5a3e+oE8ofm5tQmmxJAl8UVdW7an
	 spbYGqZCckAa5TnHNtcsILPUHAD+T65n/U45zS1YRYjbYgM6o01dPtH716dXtkDhG1+N7
	 CDjbn7nz+tZh47SEgIr5CVCU7pu09AmX2/VFLZerPksiVRl0UEljlQTnRQeqo5++GbXtc
	 SNkV2pDVeEAemwqZCt61lMqJC2BGIqFikI52YUqp3102oGxzPrUbqSR52vZnHAaAS7fNX
	 ZaRyLRYRXs5rebXpzvkVdzLd2JFI93na7LDq68Y06l39Q1ETg3Af7WZJFX7cIj30MNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T+OLGWUon2iooSSsfOuoxImFO2EUyelG4mwLJ3wlTFk=;
	b=sPfK+NJHYoUkJVAOASoCpaem/O1UdC7RFk+F+HR2FXEk09r3/ZdEU00xTI5ONk3prQJ5
	 QdB20tYf6iG55sOkPAPlV26EtCvbT8GjPX5g2ushVfOwV8s+A5RyXvJjz0YjSwydWd5Vf
	 DNU+ZpP3ltmdtjYgvmiZ2ETSGabIqQd5gnvXmb1+h7BrcXrbxoDg9oRVZdJHNbX85ca8g
	 XUWVBmwgXIV1sUC0F3Mj+GgF/q2izVpiAwyBhtnD5ImPgZntOMioOfjwxIat9Cyvtko1B
	 R3lmfhTFnocNfXy1UIZmhnwFC5meJ1aSWnxv01x/lyTe+b1ssf5kfuDM+YZ7D5gk7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db3wqijm;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F41606A683
	for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 16:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F41606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db3wqijm
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5604f82e240so105008291cf.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 08:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647429; x=1799252229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+OLGWUon2iooSSsfOuoxImFO2EUyelG4mwLJ3wlTFk=;
        b=Db3wqijm+RS+LPuXRdGg0fS7Jm90p/mstrSJtkQIMon/qTcIWXhJWcwsfVNnF991xf
         ZU8X4ZWqJfi1TIy4wMcZtShPeFrTMIWg/+/SzeTQsuygqfE9rnL/CEL9BUd0BcMojwLu
         CKZ29/kVH+O3gwvdBP9KgtC6zWlpIAw7wJQMZSHU+DYwPyWWW2WV8X0nTm6SJfujRrzK
         UY7iu8QEkfi88j+yV8NmXtI1Wm/3iqNrSkVSJQiBDc3Clqpiu+Bh0E5UCvVHFDkhU7RZ
         4Hu//wYlvxcNaTrWVtQQAsJFZZVzg+YZShpslrTLVWPZPJ493uN/m5b50UYovoZcGhd2
         ITwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647429; x=1799252229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T+OLGWUon2iooSSsfOuoxImFO2EUyelG4mwLJ3wlTFk=;
        b=TxC98BJg55oMZBYnAn/pqX8B5kBHW8pvMUb4JXwBS/ekEAxCkjnKRhzhgFJm0dxmEQ
         drXUT3OZBquKv1V4eX+IcX0Uv0ouefgxCYHtrFZrrzE5Fx4HzO3B5xsiMuZiT+oA6jDT
         s6e37VmBD81xdEzJacodbhpILr3angFPaO1fKqy4sr/5DoqUt3F+zNkO+eEH8I4wtMkd
         jtnaShhsitSAkRO3b2rPj46un/10vS9e7unEb7WU6rSStSZrUIj6bGhu3sHIEPLwTOG7
         JxAFWvrUzuuXG9Z4SPP5Lm38NVEEq8fQALqb5oxGaTJnEStye0QEnfmG6lrUaalaj5JR
         wSMw==
X-Forwarded-Encrypted: i=1; AL+hErEb1RwP2lDTk2xf6ZW4U00rQ3L3FYPa2dAnDis0Tdgx4Ij5T1iguNuv9AGogQV22BAD/pZACovigqhTYU4nNCuH3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKzGx4Bgw7eAdDcECIhy9VzY5+PENkTy3TmyIqTEu3oNnoAG7S
	6+QD/apQfNmoK9qJeX8qPVlc9LlNGJ1kbHW4mRYgBK3whP3Aq9Hj1HeP+HNgO5sDpigVBQ==
X-Gm-Gg: AZFdTZcq/teE+g0VpFBL5r67C+K4P3zf6ScjJ/Em2jgSvZe7AOZSp+1FOK2Iv07Fv5x
	sGUuQ9ZOiS8WuvGld8XnY904HTYpkUxSvL1HnGzhZ+wS79n3DU0pAjwKqEJTC9RQesm2DlfRgxP
	8Efuh3FtEVfXaeKV696DmVUTZ8PNPg07j/UifVY0yjC1k/DVsIx/GyBzvsrFLHluAjBO1tlBOZt
	hQSW5moeOieuEtmVYrDB0XHwSX4AD17RHjvxXkz6u8rKA+Uhaus2SOS8VzFHakoNl8NvXmHer/b
	BB5R/lLYlRKxEZZPUc/VgA7nl8hCpGojAnwSwvtRlGzOd3CvGCBSHuWAJFBT+qoXScmhMhKg1av
	nN2MYb0zFGzZObaKgGiyYXW+I8LS/oh9cHz2XCBY9hxlIsV+FqcaLw5A0M0B8PRcCFMYg3LlIVw
	ZMiXQ15WTB8P3J3sd0KJVUEdq35fCPM7XaE6t+Tly53hoFh/R9dQ+UM9Y8MzEHB3unCOLC7s5It
	l6ORLLe6kgFjJ39zicEyknZi5r6Xx9UJC3O/CtV+/2KVLCIim7VA2YJ50sM6diZ7iAWPJ76Hcjf
	G/6kALJOR5ZkD4xRSFoQHxPIJEXcs0fTSmloeTTiEXK4Hlp7Yzx78nXffgt+NXtjDJbSua2wK7C
	BZ5sN1LbnCQBB7xhIigifG5s4uoWJF4bwfDmz/PAHFVzIvrPrq0BjQpsJM4WzFqm1uBQ=
X-Received: by 2002:a05:6214:1312:b0:924:7d82:f195 with SMTP id 6a1803df08f44-9249fc86411mr499146596d6.25.1798647429461;
        Wed, 30 Dec 2026 08:17:09 -0800 (PST)
Received: from cachyos-mpg-x870e.home ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm283408026d6.5.2026.12.30.08.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:17:09 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: larisa.grigore@oss.nxp.com
Cc: linux-scsi@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 12/15] ufs: pltfrm: Add a flag to manage fixed rate clocks
Date: Wed, 30 Dec 2026 11:17:07 -0500
Message-ID: <20261230161707.272735-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-b4-ufs-s32n7-v14-12-3de35659645a@oss.nxp.com>
References: <20261222-b4-ufs-s32n7-v14-12-3de35659645a@oss.nxp.com>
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

> Add a flag to manage fixed rate clocks

Tested with ufs-exynos passing UFSHCD_PLTFRM_FIXED_RATE_CLKS and no
freq-table-hz in the node: boot, storage and suspend/resume work.

Tested-by: Trijal Saha <trijalsaha2012@gmail.com> # Google Pixel 9 Pro XL, Tensor G4 (gs401)
