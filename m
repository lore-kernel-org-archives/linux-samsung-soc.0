Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696342;
	b=wT6WqFeX4+0zlriW6a6+0G4lK6wyuENlhwcKrX1Wqg6AryaGjMDemVq3Evf6+Y8vN8mn
	 ooLkrfOFYbroftIulw/rbfNOU7hV922FW+Xis7uFGCCcCmHrjJm5SPBzpegWhlUY16Uh+
	 SgOCPQFBpkpCAkJlnye02fNVQhW5oO7Ckd8tV7PnhPbyocB7wt61l0X+TB1nCWj7IlITS
	 XCNTa0tujRlwDi203aVmeCXgzu2VTlobebv+FY+gC09Jni1ydzTSJTcDErEJodgMBSADC
	 Bntj/X+2vFafoN/EifRYGfQ90/LMPcSOVZDfz1bXyadm1djSuu262TBW++PH/5+5clQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=34EJmXhk2IC2i/dH8MpcAbYYWMrcdsrULv6aSQ+MJu8=;
	b=yajscJ3sVYqTNBTHyJpaka8A2FKDN1ce9yFtHwzvSLqZHTdPEWi8cHxNcmtle40shjdg
	 03z8JEJET2u7edydhCn4W6rmQyX0TiqVZ5ZJhacQLaxll/o6crHMZ68jLP6ec5D5yxNvp
	 07fvc4eAX3RIqAppJdzGmn9Snt9f29jqngJ8PJZrJyfbY3WHYhFP0GSMIjHhEZkVQ0SQH
	 ea3Vv91IOHZF0wfoIDucROFJXI4tgu30JI0z0ljkpPynN4SiJwk7bXFrWuaGle6tHHh5P
	 L+vTtPxt+rlP5Tjk5v8JozUGUV/J8OL7+RkFzwUXvaZgwMe3PuIbLwIQusFEOO5QGuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wP4FXyeG;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A9A606A685
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 05:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A9A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wP4FXyeG
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso14228311eec.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 21:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696342; x=1799301142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34EJmXhk2IC2i/dH8MpcAbYYWMrcdsrULv6aSQ+MJu8=;
        b=wP4FXyeGrSPTqgdM74bZWGIfh7frxevFy8oA+6kv53EKQ7SB9aysu0Mj5PwiY0bSRN
         1pZyBW/pXc+O2nNkHEmSajgldQBNE/GvXVbXsAZaonmI028IuWUyg7xOPUopeHcTgEuK
         GxfHlvMq5OB6UK/AVaBgzZkDrRPW5G1e8Zwm5VkXJFVbFobII4lhA/4mgB75YC/08clD
         8kAFhrFRVPDR/nuL/3s9d+h0eG10ILW5aTd8tt+yh3dMBj2KHEa10A88rt0FuhyXRfL3
         lAr49gnICaVilDIvziFLPo86oSwjBOR70bf8AoSbGL3npU4XZSYK0LNTDvPcjcY2hZWk
         6JmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696342; x=1799301142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=34EJmXhk2IC2i/dH8MpcAbYYWMrcdsrULv6aSQ+MJu8=;
        b=lj24xUxeZphfXPvPezFGf/YYDRhPbwviBnMiKlL0OLx97UMJAMzniXl869nc1ioGqr
         soGMMZATAJcQO+YVvI4mxcA05QxOUKDyRsOhgN0n2Z1uM2sw08pRGbHj2iP3aq6IW6tq
         hScd73nPBeWoURU7HD5hZxmzxmzwmJ6M6yrXKbxsSZVw+1uxZ6JsrBrKc3Au3P16Sz7T
         YN9J1J5AzfdLqH6pIhBjtyWIFOpxcUiSfg/RI0Lsa4In6/0RTurvcPFRo5D9weqofNIx
         nxhcorJgYqpto1DmOO87txr8XIrALnc51fHXVzj5sTWq0S5MB/tqhKETVplEH3gJATLi
         NKPg==
X-Forwarded-Encrypted: i=1; AL+hErFlCjwkjm2JhlHRZSinqKlMl8UoW83NYAkrj6gQP65xLWKEnUjVm6pYI+e0T0mCf9xK1RCDWlCAgZeGOy6ix3U2MQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmw5aNS4RjbaqJwaHBv0Gas/70LjqPN+DM/9vXdQ/3/vWj8zAV
	zKJROws5w14eb4yk9vAtil7zuC4DxGHw94oXSQEn3eiBT+M6K4s/GDPV
X-Gm-Gg: AZFdTZfD2dmgxQ+nZHnLnl5ArXWWP3stXu48GGpzZWpnBPshr3ihYdXUo7/NgBDOFKE
	x2MWGE0nB8FXESLD7FGvfFV17ZT7pSxIxo8C8rZmBqr00eid1Bv8O0mWIaq1CyW8mUKX5faciKz
	yztoMn42sVkx3Qb6XELV5zXbqKsuzRN+O4vSkziD0TqnuRqYiEvXbx09V9EZNtTH+l8/JRhanmq
	ctg3g6laimxDx0z/0L8CSSbYjJ7hA2ur4NcKSoXX/EHMb5hMfniB6C3w5KAe9ZhLlE8hY4VIOLq
	/8fzxpsmHT0VHPYe4rO5WlkfJDoDdaCb0uZYJTn6xTDclYwVnYkzwT+Fl/L9bqEydvot7wsx6sW
	nU/4q5mQkOtCDBdKdoCJLJKZF6pZI82arVHwoHfXYd7FrEwgcYBQ5oc8WlEOgQx8wPEcVpeJvGS
	h9M63l5/qpV2W+0qutw0bCcQfpcp9ZEN9MBgHmFCni8YxlDBRlCV7VkdT+gb61ox8RoN+niNqbn
	0sWru4aC72UuSu+JDhBK9evpg8yWelwv+R00l7vDQhPK2PDphXZ8WyBW6oiZLegg+DqeYR14zQY
	ar3XBO6y6rAx/61EqH/8fHWpHmXeb2Q2sIw=
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr27043589eec.29.1798696341563;
        Wed, 30 Dec 2026 21:52:21 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm78013215eec.11.2026.12.30.21.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-samsung-soc@vger.kernel.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: s5p-sss - free IRQ before killing tasklets and disabling clocks
Date: Thu, 31 Dec 2026 13:52:15 +0800
Message-ID: <20261231055215.2176970-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293163@kernel.org>
References: <20261230175202.1827173-1-0xbeac@gmail.com> <sashiko-outbox-293163@kernel.org>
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

Hi,

Thanks for the review. The finding is valid:

> - [Low] crypto: s5p-sss: redundant devm IRQ wrapper with manual
>   devm_free_irq()

Agreed. Every exit path after requesting pdata->irq_fc now frees it
manually (both err_algs, which err_hash falls through to, and
s5p_aes_remove()), so devm_request_threaded_irq() adds unnecessary
devres overhead.

In v2, I will switch to plain request_threaded_irq() and free_irq().

Thanks,
Yuansheng
