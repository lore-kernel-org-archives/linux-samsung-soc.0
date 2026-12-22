Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955794;
	b=VBWJtt0x4r4nK8xtnEFUT0gBQYWdKBCFsALvxQiT/OQeTNDcWFq6oCP3lgrj2D+q5m7W
	 E51WMmwjEy0YGZH3QsxuGLkMdIyKT0NEDse4nOGmG+OedvTjfpKAzTna3yMPeukBynD+J
	 dlXhhrBXZegsH4xc3Tr+WgKp5cehVtq4hbLgKWbvlmMXB2gzqgyYMaHW8Sx9ovOgHrM0q
	 rAph0HdS4NWPuuxspbdY/bFQUbcJRXkuntrEL34DVSs2y9ux7WcK47GFK5Aup2wWHUX6f
	 OSzwbHYprcRMb8Nux32jHTnxhwxAHX4vZpRis3ClQMttScbN234vn2F6Rjujvd1xKiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
	b=V/nk9IGAmyEanHeKHyMHpgPYH02zfR9UV1pYgvLkzUf7xNnAK1dQNUp4gRLhS/qhbrap
	 uIqyaVC7IQh/yWBbuOEJiItBuX7elhxJD34bIkCycyxZdqDxE+SuXL/MvGd1CUuRn9nD4
	 AcEflGhkf3EgxbFQoBJQN9f1MxgSBwtDDTGpCjD9LZj6UpYTmRkWxWiv6GTJN0oBiP1iU
	 exTFnkdwQVThoGyhEVxOCX4vWY48cP6sLjp3YCu8z/+BSrmNLOX/J5tXHU8Kl+Hh7i/sQ
	 D5REM9QwIBkhhpq1xEHfuCTyn82GlVexRPgsL04ZrntqhjrQLC9yUrlpWUJSyUceSrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jL1favyx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C7660A380A
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C7660A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jL1favyx
Received: by mail-oo2-f3.google.com with SMTP id 006d021491bc7-731620c118cso304068eaf.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:09:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955793; cv=none;
        d=google.com; s=arc-20260327;
        b=FdGOVRsr+dr9kp1tIOBanzZgzOaUk3ClELCJIBY8mQ3QpJXy4s9nHZW8WGLLsx/AEZ
         zBteuS7YLlwREe0TBO2bkZFBP6IqIaPJz3aGIGhr6m7tCVJ7Po+XEMdN0VYMitgwyIZm
         sXnUmIhvy8GbbG5rF0TUe8w5puf1ceBVvg6l8Azgx+fMMOozBl6KJgDjuAsBtLW7QsyE
         GqOJJL5OQ9w6/VA/RlIq/SLywy/l3Derz/DytgzB/FFNXJLTjaYeO7F39UVJCprikyma
         2uceYBjrvIJuhRh7JUTlZ9twNSeuzOiVNkcEIme9fY1Tu02pgnz16tltOrZ4xr8vMg6h
         9rrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        fh=ux+bwf0IrLlEyJNT05CmL+/MWj2ZtSjv6I7b/FlvUDo=;
        b=clGTlCmv/1I3k/EVCsFIReiipuR3NF521feYAW92moLD1yVIZ59M1mx1+6r5kUSD3O
         pc+KPh6dEYYyty2IUrV8ubJpE6dSDzzgqt+hKToHXeR35fNzCni+Z/EgFHawpO1vSiCi
         slhs7kcag/fhePfmJVHASF9dlJQnXNbKzEJL0TNrGrTXQblKCRTnb9of72rjuDbUavNR
         OPhpjn9rRuCid6ODxKIGBNfeleHzDJO8joaVZk2+/YYjPCkxCj7ygiN3dK80UQEkuEtM
         nbMX2k4fNf9qrT9tJs9MZ0c/gUslUGwhh+9rR/1KYhr/jHOZBn8i6MM1n99vTEDBNyIM
         vrgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955793; x=1798560593; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=jL1favyxueF4/FNVvK419Uy5Po/nHzg96ipN9Q3sB7YEH4Oscaw8kO3LXd1metwVGW
         LC5DXBA/gGLjYIM7/OiHcoHf9zWG76YbfDR2Mz4KAgZsVsG3s00Al2EA3vXn3OV0H1mH
         i/WEfrLLD7vHyVqKEl42jNP7+d7gXwrtjBJ8t5WHDMCfZtTDKuwLEVOBVX7GqXgMMc/+
         wTk9q+sosDZ8Lyu4fvzc8F3akGnIQiR26uVDb2H1VsTFXYkcScNCpRfmPFOsb1o03bHa
         WOhP7AghWjfFSiQjjje2e6EtpyI5U5xZRZkF5rCqysoQIGmV0Wz5x8AuG3aVTLWE7nn+
         0Uvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955793; x=1798560593;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=QkMoHedxVtOOhim/yusNtjkLtTiWq20h2V5E71hbuEhir3GLzY+JEnDAURUSSqoNdV
         GnvmtZ7vzRO1JXrd72RedO/afzOyLubMPjMpLdGIVpuk/agk81EatC8Tr8HllfqrKO0Y
         unqV6sykonohb8DV8ix1QWkw8D1eBiTpzj3njxEMHyW0892Mk3Ypk8Io6sVrDU9I+TwF
         2Y7pz+dGjBcY+GlHfpaAblsA2wxp7OX8USafttxxPCOchR/0LzOqS9Wd8OicuH93GnU7
         Wg0fS7PwJiCWonklaNjfK5n2xr43RZAe4YeXf4wbQaydRxVmWMUl8KRYmcBm9dLAg8Gv
         0iuQ==
X-Forwarded-Encrypted: i=1; AL+hErFatpzIlLoA0jHTke+HKwbCYMomHgi91ovxgx2/4r2iVh3mg0j8QOuQDw43bIf8q6ZhLdk/LpPntw6xDTgNYQl7Pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGSvtX2YQGjfSBU9UXNYMZTjIDCHOfMrXuisSDaRwQ+foSa02/q
	klc1RkADlVlBp+9YjTfKO3Ndz+aoRhX8qJkZ43B5tb/2n8D9QYqyyJEWGGxsG/O61IegWU5mLTY
	f5AThgvGeEsB3oTD62wFqz0jYtOJmwd4=
X-Gm-Gg: AZFdTZcK3MAEI7YdnUVebPVWMZ9qTWyzLbq2W3ZZ3Ny2PuEnO65PkjQUW2eLJ6I6TKB
	Qt6z6I1RqSV5bXq++qrpZj9jOCxXbRTxYlJQzm0+4kDc2XpgMTVfEbr1HXT4xrBN4+Rf5Dj2oIZ
	vbLAClltVyziUGb9UjCvyXF2r59DzLuBBVAuBLbcBt2krHE/bjM6sUMed8sGk42+Km/iWQb5gJs
	aRK3RIIdgEHRY5SoMmP80nVEBPSmSxbB97VYyb1ntbFenDKfz1AnyickvDwVZbypyF6/sLVPGbE
	BADoxJeB8nN2F0eqj1RD4sWih8M+un0vxsahV63RoNteuaSXlbWilWhbS8Uc91Dw/sFurlDWJa1
	zBBnFIZvedWk6N8UazXIm6wRH0BsKR9bUFFGrjxhFen0vsF2VNDOSbruO
X-Received: by 2002:a05:6820:2906:b0:71b:f012:5ad3 with SMTP id
 006d021491bc7-73ac6678cc0mr1931273eaf.54.1797955792878; Tue, 22 Dec 2026
 08:09:52 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:52 -0800
In-Reply-To: <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
 <20261220-power-supply-max77843-charger-v2-1-d84ae3806cad@gmail.com> <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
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
Date: Tue, 22 Dec 2026 08:09:52 -0800
X-Gm-Features: Aa3M54qBwcvRw-u3JbJOP0GwFgHxWGTCT1PjTcoGZUg2TJDeHW7ouH4S356eOp4
Message-ID: <CANiBRxddOW7=VQ36Cbmonp5fzyBgCEPhf1VUNRufnHtKN8TXQg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: maxim,max77843: Describe the
 charger child
To: krzk@kernel.org
Cc: cw00.choi@samsung.com, sre@kernel.org, lee@kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> There are no resources here, so can't it be folded into the parent node?

Yes. The charger uses the PMIC regmap and has no separate firmware
resources. I removed the child binding and example in v3. The driver
uses the parent's firmware node.

In my held local v4 draft I dropped the dangling of_compatible
strings from both the charger and fuelgauge MFD cells (neither exists
in any in-tree DT or binding), so mfd_add_device() stops warning and
matches by platform name. I also fixed the MFD/MUIC teardown
lifetimes and aligned TO_MODE/HT_MODE status reporting with
max77693_charger.c. I'm holding v4 until discussion settles.

> For the record, the original work from 2015 was apparently never merged.

Thanks for pointing that out. I shouldn't have treated that proposal
as an existing binding.

Best regards,
Jiang Tianyou
