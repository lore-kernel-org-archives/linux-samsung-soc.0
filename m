Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955805;
	b=IXqIL7mafKSfMZTERZw8XajmbFsoDL1PEmCUQffFkkk7OrDeaako4tMs/PELofrSECqq
	 ufCf8xqt3pWKLjLe/ktcruD/EabV3JD/sXr4AwgDOXX8g98O5WmYydu7XmOx/ziP1yhj9
	 +wanJrLaszpl0vx0eiwlQHR5LLiIbKkKt01qYzHhFmxeeG24KZHfjDobdqglaePNq6NT1
	 7FNmwJI8v6zTsUMow1pS2ez0RbWARNShDv347dDx48XpBdJEGVaCyvXa3Ht6zHR0nWgjh
	 +xB7155R3bdkmiu2bSmVhczz47Y4ABvc4923RFR2dQ4rUA61L4U+rXkEfy1ka4FFemg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
	b=VRTDSomgeML2ZB9XY48tt6LddXQ1QJENnAdGFolIZ9Jqf2h/uro6tCGbmyCx+U1owlsU
	 qDjMTaywUxASqk8wgHFvaY4qzhg2rC9ZxNkgo+lQVOJgcJgbsOsNzvgNVh8Hwo5iNBqX+
	 HyiyhYCg6fDhpCB9flvNiBuojHPsR7Q8JRnfK1xdAxWRkHiU+xIsEklW/hBIhrHIbhmOV
	 hgWmuwLGErr/WjL2vMuPvskSQ/1HeK+g31XP+BpqBA3CprZuCmTES1k6eeP7xP2wtembA
	 lXttpazagk7vDiIkQ2CQ6FcCF26A5/rKzTo3aq42HeIUESS1a+2mpobciCE2RAD27Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+xilkEF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE56606BEAD
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE56606BEAD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+xilkEF
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-517e8f05332so374326fac.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955804; cv=none;
        d=google.com; s=arc-20260327;
        b=itde8jMhsyp0xeTFTIDSSC0rwXRR/EKn/UJ9wbx1uWKdpqAszdNtM+dG+7yCP1UMWI
         HZjQ8r3QFpon0RFkDqLXdHTeyJs/8sJ1mMjV70bUryqCi0tJuU5BQI3mOhZtvTpRyEzN
         myqKZOSJ/Js8vCRRh0u7xBRWf0E9ngbHNwY74z+Qmu47H5ajBM7czJfYTSO/5oIhrrKT
         ev/Ns4WfsZe9frEJ5sYb1T4VtQIPkSL1Jn8DkdS8rWgNeX9fGsMOmLOgxCm+OX6oaaow
         gv5pKvteTIYq8pUcWGFeU20/wFJRg9djXjrGEW1/YRlIqtAND0SI5yzaSrIZNzytARiL
         j8Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        fh=+QZJsjPtf6owPT9cxddYINCA95RdXeRGgf/F586dQEI=;
        b=G/R3vH+C37hKjYZ0+4FrRxBR+RQuDWCRVGItbNSTQ2XKTtQ/f7tak5Ne045DbFV3xL
         1rVob1eeVslG23QirL8xVaiy7aZRv8WPocsfUC2ptiX/UsZmcfr0oxvFWCFwrUP36itA
         BXo0JQXiPxScsZgvxuqkEc27U2vozFUqY/sSa23MlopHqSBF3lr6BNxu0pGogzscLHoB
         oajgQTLVcn/BiY+CY5K4d9AjVMC0PGt4eQ09kM1b/MDbw+VBpLQKKTa8Eemi4hOlKDnZ
         /FKN1zji1ROQgDTm+bMv4fcjwGkz5HthtlSZQ6GYFFc9HC1oUUUS7oJqEPbEX4RYAjiK
         dqlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955804; x=1798560604; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=x+xilkEFxufWF+tFINlgNElDehCfEV4vmnlyoF7DenIqGazS3ZgF5C5D2YXTur8Y3W
         HxHLWMhgE2O9SUF1AEjRAEaCR9DPiIyJKR9tL32FmSovcQ+ShSlbBFWR93Z2gh8DK45z
         vJdandu7kley8B7Yd1Awb2wYRo+rHGCHMFBUMCAY46ndIEP9WKbklRLW146ZCMTW4nY/
         ZW1EWqzdZcMh2LxYbYkVxvVvnxOhbhDmJA0VDsd1fsdINIDxPdTt8nsrtPohk8n859MT
         tQ3f4BdgjPPUsz8t7B9Lv0pXNG4hMPCK8rLPg1ASFssWkm9EbhLbyq8xCeXNDkZxTBcU
         j7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955804; x=1798560604;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=ziNWiDFpivnBZMGoDd/qVn90k8mAjFbAH7BqMjhgbyc7RvZguAViWx4vvqQ6rAAlP/
         9Wr1uH39HFntcqD4G4VWmpRdYx7w9L61s6pvhrENAuOUYilFLTHeUHou8/TqYKNAQxg+
         I1NHidl0OmLjq09escnpqQW+7vgilrnVG14lpL/5KjTGbnshxHM/8FOYDYRoDEq34DGE
         NkvQN7u/XoT1QdG0/Dp8usiN2B8moXB6uupI9GMI0DsfufmspIzbY530oKhb+oY60TeS
         Pxm8SnOmj7sualuFmJt8c1/BlJFsp53yA/o84PbwcD5vAry/6UZnhVXkyqViNIJ2MDCA
         sMmA==
X-Forwarded-Encrypted: i=1; AL+hErF4rcAXCGGPW8+I0HcXoNx2IRK2QWNihGS10xfgMEODsYBPqpKETg4Rz2rizhAFrCSuK9qH6UJ9gdkOEMiKQwa3yg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDoRxbWD0k8zcSO86HKhnJxcXNyY6vn00IUlovoBG1d/WnUb0V
	I6aLrJrq9ttfQF8Eh0kPSfcf/qc9BqqPV3bv3XF+QEin3Xok60x4SB7uk0iMJlfY4Bydxo+T29n
	HdRVjohg4argfvtAYa7exOkVp1pLKUoo=
X-Gm-Gg: AZFdTZdTjMowTEG6udnV/jwo7/3Ex6hLdaZo0ExoHzRQyf1CQTD28BSnZQM86uzbw2n
	uNrBm+PWBxMfgX1nw0HfiDv/3/lABHoCwbj0ZiZJCJXfPUHfwZ8WHTAxDKrJnwad75f4jriclSh
	xYQs0pMFq/nWhJX3LmAb1Ee4UUmbBXiqS8tVqmuAWbOTrp68uitbzPFVODFkQ4ONHkhT7kj2z7R
	B109nNTOGmaEbwMLIz2brgihfNMUcHPKpc1VpJT+l2rb9hb0k1AmZwY8PMCdBfzO0FKjvr/lmfA
	o4MNSnObq1SkRZevGwFNGNmp8Kq/1AvCSGDLGYLkfZG07JoAM/Dv6lMvP/JW7Xuv+8fFwxSMeYb
	YLniGd7CXAxM2QcdY9XogLYbVzvj/urrXH1r0CVJ5ohSvm/04z0jk+ssfog==
X-Received: by 2002:a05:6870:ed8e:b0:42c:49c7:a499 with SMTP id
 586e51a60fabf-51a72b898fbmr2060063fac.3.1797955804059; Tue, 22 Dec 2026
 08:10:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:03 -0800
In-Reply-To: <20261221-didactic-naughty-bettong-89c3b4@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com> <20261221-didactic-naughty-bettong-89c3b4@quoll>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:03 -0800
X-Gm-Features: Aa3M54omrsXS-3p1Zst219C81yjVQ192cOrsEVyKCWq8UJ1yNsYshIS6m1NuJwA
Message-ID: <CANiBRxdfM7xzq60Z4=WG46vSdSp-_qtGHmRwgoWp0TxasKRbfA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You are doing here way more than new hardware support.

I bundled three changes to the common driver with the SoC code.
The new power sequence sleeps while signals settle, the additional
clock paths need their own unwind handling, and the internal HSIC
link has no VBUS supply.

I split those changes into separate patches in v4. The locking
change affects the existing PHYs too, so I'm checking their power
paths separately. My held local draft also fixes HOSTOVRCURCTL
ordering relative to PHYSWRSTALL and clock-rate rollback/restore,
but remains on hold because the split doesn't resolve your question
about which clocks belong to the PHY.

Best regards,
Jiang Tianyou
