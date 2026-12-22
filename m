Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955791;
	b=P/VfeurzAr/HlHxIlOX/gxjMgrqOdGNoYRF11R1xo8G4JotbpHO8iLAp0BTVfejCdoqk
	 Hsiavr3ROzETXyKzdnhlCUfMI4l6+UL0br5UWBagD7S9PdQjqr8SES79PXX99WZ6LD5y+
	 pTe3I/5Qah9GNYP+J5AXEWz/dJMlxYIqpHY5zs56sdt4gDnlRkZy+MuyXJY8vCcrtYgj0
	 +8qFIB2BtLVSzmMURytHIkZuE7IQ6qLCnCj1wRU5UwldJI60pXqbxWeL09XG7k4B7wLlv
	 XiBce/A0z58Y9F211VJDl9ki7MpPTnMcVEr3omR+nQHQKjHnVnhwx7on0ZbqjRfvSLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
	b=VgJaqzo8DM6+zVArbxKDx6KPYVD0gVAKNlIGDfN+fO7DbIEiVZ91wf6RIjNt7DSF03XO
	 /+ySJbiILLV9+fVkZLGIGjKeufREg0qHn8ZjJvqlTEGr+hYtXO9+CDZxKqVhTssKUsn4c
	 PZ+U27xaUT6aWRwyose7PlrO2agOHxdPbf1biPru06wr2hFcszmNzdINxUXFZYcNzKmfL
	 B7eK4nXUu6dDIlCNz2+zkhpFUFDl8ypIDmKZtIx9jHV9NYOQRHJ06vf93G0HpsyvspJWZ
	 d4TpszlhQUh70xgRVsdQCjTCpyV+e6Cy7ElruO7BoHuKk3MGMvjUCCmNzPEG3+cnb4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW49wG0y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33BA606A6BA
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33BA606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW49wG0y
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-518a783d3ebso117185fac.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955790; cv=none;
        d=google.com; s=arc-20260327;
        b=CGHJVrM4l29kUFwGxS9b1qrziHY1SB4M8ZHjPGw8mSSXz3IJhGUvQu/njlOlN7HPIe
         RN+/HRr9cGjUtlJkt7DlJLb7fgYBNhrmsG0pd9LKlRNEkDHisoJCgR3jSmFZ2wBDxHNG
         eD51Kpmyfn07BiWYDuER1DtiGNZsyCCOYdxoyZ8MDaSHkhjGVngMWDftlZzn6XxwkRPt
         GlY2bjur0zu51kL6OSlGmSi0WZ5K1JbD+x0hLIoHf/qmtpX6JZp0gj8QKJkZrWiZgBuH
         QUuFuObbRRAkkflUeP768sK18CCF9M9C0xnVoUPBHSGOj7cQk8s0jGJD0YW9hpblj9yE
         Qmxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        fh=kGhoeiu247kBMIhkUomt1wdsMFQIooRNMDqq2eas5Cc=;
        b=nsOba8YqJmw0B6aS22dAJr7IUZjox0VPdijGuYxfBxV5s7nkXHBZD8vArnVONvuzv5
         4tJeXR/c29G1r7d5Hab7o4WGKxqRqs2WJiEO+6IkoDwXpSho0629hH5KwXjzP7O42fwc
         L5GmVZZQnC6H0ekg3BM4fJF06Gn5zkt36VrpS50gyItsjZEnSmBPXxmZkrJuj8A/WwjG
         BOjRc6SqtPtCmec6K78mG21+7yn2Ln5NR4JkSL8zGEhH4jXihdwMgeNNmeqkpXBy5rte
         VxhSmV4bsDGShDpXnVLtKs7O+F02OUk9RAFjNqjceq0BF83wk6NsGUBwtwX7RL1+VtD+
         K6EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955790; x=1798560590; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=aW49wG0y8xMQnPt8g3fUWUZXTQMFYbuK2ehsV+q7pPIW6EQT03k8niqeZ9Yg6OZzUR
         VDTNVZQle+Ytw7ScNe6YmbB/lmNAz3Z6Nij+XQtCrwGCqDWStS09hZuRmwjXcQNHqCl+
         O19OU7bFfix/k9tZgu6NsJj0y4WMp9sBXzWMjg3T+40iPFuXqC51rmIfMwd+U9xjUTzV
         Q9hs3iPdZ3hiaCvLtbxB9M35tc4O/GDAu9PUDIduIycfQpp9MRNhvGTkqHjmOy/P1wqk
         LasfPMy51adj3ovCzDUd7b3YZ2RHKI+EXkOhDeRsdTjeY+/pVFD3oTsdiLuxW2+DS0uQ
         jH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955790; x=1798560590;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=bQmRhXpIjQN1JIg6fUvJQCCWTb96/jArxLSybhUsvFc5QHuL/dJ2IG0AvwtqnoLxiy
         UWnRW9v/UYa0F/BSetogFq4Jwic9YojudEd/nqisSQzE2ASLpyXsw+EmLx5VpcB8en6E
         FBS8p8888lPsYOuQ0pISjB+wN/9tvGXxiNLY32YZ+l4uGQMFeOeFSQO3VjafFQoCGDwp
         Qpi81y0tyldmeW6ORwgh7eLCAabVFJFecXci5W4SG03X038kATR57Ft8LdlgjblaugG3
         k/HiTJXrBUnVyTO78xnRGmKLMOWW0wUTwjANH/dBbHC531wYePgvarv9gR6OP+XMqLqA
         32bQ==
X-Forwarded-Encrypted: i=1; AL+hErHw1zqvIQpPRK+JMaMu8ea2v22ij+c/X+uy0xDOCfjM5WOTdPQljL9X9CZNH3I1BozGbCfI8NuYP2ipYGsGFxFghA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5geLsW9ytsbbhn3wUGozYtLyiXFWol/b6BgQlGpqCd8cox88y
	KNVFDzUqWSHDqOihGGuECdes2ZQCdQZZY0kFCWQnQi78QYPD80m+745A7tz6mzekzVTNcQZ6L9Z
	Sll6kAqQMHet0Ru5egvOabiYt3iJSFf0=
X-Gm-Gg: AZFdTZedWS7fQ0OKinJAvnpAx01Ns78RkKB4pGTIqJ9SgRHYqoDNoetqGpWZ6/Thode
	Acl4AzRxHJM3qfLGVgrN0OEAlZcvquXiHw322H84XkoMi8uWidmjbP1WmTGTqO7usnvCKSIidVJ
	4f6SK9yiu1H3jOi3Hpvd4I62xHiMChLkFViKA86N9GHoNF3yqkiwsaxUfzyx4GELSfvySxheOR+
	BRghpavrPsjkDYye7U0DrCowjYC5kYeMswYnhXB7Nu4XK1KtG3TfEO2Nr3I5Hi50W36+xovU/FU
	nH1J4ul5VXfX/DMoOO1UrM84K9rOjOWrtCIPmeSNSI98mnSoWfMXHJMXE6Iwr1iBjWx29jLvdCb
	I65vuD9bZ3NpwckOTZL7DtJ0N0FY6erJtH9bki0jVbF1NPQgw38fWFqF/dQ==
X-Received: by 2002:a05:6870:c49:b0:519:92ce:7814 with SMTP id
 586e51a60fabf-51a79a87899mr2183516fac.57.1797955789720; Tue, 22 Dec 2026
 08:09:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:49 -0800
In-Reply-To: <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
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
Date: Tue, 22 Dec 2026 08:09:49 -0800
X-Gm-Features: Aa3M54oh8jbjJxPL1FrLJU5nwPnjN819ToWCsnHPIlNetXECTf1lU9Fm6hxVsEc
Message-ID: <CANiBRxfy6OV2x_axsYo=QWq45tKWxCQSxwwGNAS=U-oiW5rnJg@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should provide all the data of regmap or just re-use existing one.

I reused the S2DOS05 configuration in v4, but that left a duplicate
of the uncached S2MPU05 configuration and no upper bound. In my
local draft I kept both existing configurations intact. S2MPB02
has its own 8-bit regmap through LDO_DSCH3 (0x32), the end of the
common register range [1]. The entry at 0x65 is variant-specific.
INT1 at 0x01 is marked precious to avoid incidental reads.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/include/linux/mfd/s2mpb02-private.h#L26-L81

Best regards,
Jiang Tianyou
