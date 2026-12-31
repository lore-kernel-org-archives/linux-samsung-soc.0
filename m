Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733367;
	b=zCjxhl0UVK3XR2H6c7qX6LPkzulwAus6HNjtO4Zm+ccbZGOKclcnb/YP7D/N/w6F/JSw
	 7eRIyvoZEdr7+GjP2wxO46UvfHbynWMJ1Hg2Qe8sNyG7fOVHB304J3c3vE8s7U4CEoum/
	 BNAw+QRiRjNOxTe4OukxQJ5lF7CdatAuu9SXxrqRPWyst1AQqAeXgG/myVeGMiB4u1GLP
	 EOQ2wMr1RCbgwlePzQzzQaJH7xYCyPxqX8fBsbcDN9lkwNKHaJEhb4i5sXENgNXYF82Hw
	 XKe7lRg42nLA3P7MT22/p4+9niC3kselSXaRwo1e6/SfD/pE8FBX04ZgE2hgiYzsPEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733367;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=muNYunflqXFTXtRf7blV+ThOBJXawSvjod0KWQ4YZaA=;
	b=BqLgxDfeCTY5Pca3Y9ZcX1gxqkMMIqNMQSk/ULrEjy60/rtg6KzdLjcqY1KO6/YLZWwO
	 GSNMW8nsBY2wJi4r4nfXewXnO5UujRkYe5/xbEMTN0YJRLVqxGf+ZrlFJgT/QzwjcaX/+
	 1bly2qIdNxGbJmks/9OSr6O6h9NNxgf9fMQ0J52EGJ7C6S5Lsk1yCBtixCkmpYQ2EdnoF
	 jJ1gMZkgzcS9hNF47dezMPM2VaMISBEolY57W/RfksPfM6v8Tstno3Jf0c3FVu5mNataj
	 uRdp3sp3OTiJsXbX8r+G5HilPxMBz9Jend9lrczd3TEAmnNjPPQ4unwb9Jx20m6j+RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M2NEwlBG;
	arc=none smtp.remote-ip=91.218.175.91
Received: from out-91.mta0.migadu.com (out-91.mta0.migadu.com [91.218.175.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A508606A31F
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 16:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A508606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M2NEwlBG
X-Envelope-To: linux-samsung-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=muNYunflqXFTXtRf7blV+ThOBJXawSvjod0KWQ4YZaA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798733364; v=1; x=1799338164;
 b=M2NEwlBGCu8LsfOWqOXfglQW9tVmIB9pOEmMsRmSLeeMJkxY3xZeV780hxm5Ah+hbHAq0SbI
 lBdbsTWQqmMkWIaM5QVDtARTGR34Jq4qarA3o0/Xa7c24Go5cWdcFeDl0R70eVLyXqXl6l5K3zX
 EQ9vRusCzozKkJlaIqha2yt4=
X-Envelope-To: linux-samsung-soc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d560786ca8970c0f;
	Thu, 31 Dec 2026 16:09:24 +0000
X-Mizu-Trace-ID: d560786ca8970c0f
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Soheyb Boulaa <commits@soheyb.dev>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	linux-samsung-soc@vger.kernel.org
Subject: Re: Pixel 9 (tokay, gs401) port on 7.3.3, for testing
Date: Thu, 31 Dec 2026 17:09:19 +0100
Message-ID: <20261231160919.129912-1-luka.gejak@linux.dev>
In-Reply-To: <K5Xo6UcgBuaY973YHN8ECChW7fZ0NRLLcols@soheyb.dev>
References: <K5Xo6UcgBuaY973YHN8ECChW7fZ0NRLLcols@soheyb.dev>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Soheyb,

Thanks for checking before posting.

On December 31, 2026 3:27:55 PM GMT+00:00, Soheyb Boulaa
<commits@soheyb.dev> wrote:

[ ... ]

> The GPU support is in both branches. I would like to post it to the
> lists next, written against mainline with the gs401 names. Is anyone
> already working on it?

Yes, Trijal and I are already working on upstreaming GS401 support,
including the GPU. We have Panthor support in our tree [1] and plan
to post the GPU patches as part of that work.

[1] https://github.com/Trijal08/kernel-mainline/tree/zumapro-google-caimito

Best regards,
Luka Gejak
