Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625711;
	b=5W1LuX5QFSUZ/+Z40YL67oYwE1mbDn3RA0NgV/9YVRZc828ENEFKW1TQu3LhFU5TRnWb
	 21Y+rOremxfLp8Ov106QnM4fpR1zXcnMXHyC4EZroOwQMcF57KjST+idp+5fK6dUD5Ujt
	 5nzqbrrx9K+uVuKOhG9t4z38gCCsShpTyBUEu7PbQVXiSlXrtcB/UxC52xIqoKzirzrYx
	 Y/dxP1V7gi1B0PEjdgpvrNZkjh+3KX94fUZ31P35r5e6MAAu4rWR3zuvpVrncs0NIMu8x
	 w7BfSbQTw3EJPiwzcVJRGLb024sVjZvWGKmH24Qvb1MAQ6vitrI02WztStCr9X5agoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9qztKzCnXTtuCW/X6KnROJ08eZ34bkFABiXtYpUPrtw=;
	b=e+F9mToU3+WgYToCBr7pQdcZoik6UJxof++2VWOv4CC1EEX5Gw/kxeohngj4I0YwjdsD
	 F0lDXigjeN9yDCrt1mSrAdvt/it29O4nU9hG4YgM46BBncKyc6kOvDu0OIJiYDF6mhhjA
	 NPVwt7P5478Dhg0PqlGmTMLYH0ZYm5vIbu9p3hD41IjMee3IJgDY3t8cuaU377LqAJnB0
	 dDTr0892lZIT2jlHv1Ive+i8wiYBTg2QKbN1U7R8i9UnyDhBO3W9N58+f8YVdyRIeqUv5
	 H7+UEATC3jK8wDGqLSyGOh8Xqp9cqgtfkIL2pgXHcgq5hHwgBkoGa420nEjxMbT7xOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZgJK6qHY;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6654E606A31D
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 06:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6654E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZgJK6qHY
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3217263c88.1
        for <linux-samsung-soc@vger.kernel.org>; Sun, 06 Dec 2026 22:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796625710; x=1797230510; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9qztKzCnXTtuCW/X6KnROJ08eZ34bkFABiXtYpUPrtw=;
        b=ZgJK6qHY98MSBtWC9r1QX6y+KSF0uSUI6DZUpgftt4bOlrelDiLrYNZcmAyjaH+A2P
         KkfIsUj6LG45potP2Wv49n+NydfzfZqsq4aU+PHeLvXCDc5pdyDrKd6p2LXsTduILrGq
         nKQ/67ZqKKrMw6JlI7Y4tZbFOVq9LFeuvFcaO0JSwlln26Q8G5gDpfQtNs/6Jfb+QRwL
         FcQ0bip58u2tv36FHuQUvBPeH4N1Zl/TD+OkHo/5Lf1nsxt5qcI+R6JcrF4FK0Q418oy
         sBZpYnibXS4BwXwYtkfVS+PKNSrfaVO8ZFyrS3KROp5C8aYVDk2zzKnSQIMYF+7z3z4e
         K/1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625710; x=1797230510;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9qztKzCnXTtuCW/X6KnROJ08eZ34bkFABiXtYpUPrtw=;
        b=xI470lsN1l6M8NF93ClBf0ylURwE6wN8gtFgFT0JgeiDEldxcEEBvm18pslyteiyyR
         D1ID2kINTQeN5q+Jodb8kYn01qWrh879HW9/3bEl5OXo9jWrRmESopidQRb3q6lg8/fL
         qr2MIO7fOYEIUFuIVXM+FemdrD7D43rComo2gTX0TaOdRU0/fczNoaJsk9ybct90y+14
         ycFDpMC2f2oKmdrJPx00yYZkfofLnZKT2qjJU6Y52sMOxwDAZikUf3qed/SnMmtjRUnz
         06LHfXP2JJV3Y04kdEJpjlxa30kBK4StkBpDqUSi9uttdzPL18fvxfFZM4N+CnkuEykj
         W79Q==
X-Forwarded-Encrypted: i=1; AL+hErGXuQwv4OcnJMsJF7GB2SiQ6nuWv4CszF0OAdit0lRbMjVXVSllVmXlcPPAiXyRJQ52edCkPdaqramlpUM48qS/sw==@vger.kernel.org
X-Gm-Message-State: AB4q+uErf8LoS81Mo77uuiABwsgQmjema9k0tIf047tjwVZNZ1ayXOws
	bKpZ1sSytgS9wKQwXZ7NAQK1Mg43WycTysAC+pzWE5zi9E9j9JkP/yOuQtVAt0VDeTK5yIZsRFG
	dkOxC
X-Gm-Gg: AZFdTZdae404RibejFaNeCSyjr+OSHbAlaWvLJpDN+6Dt6GZ3tL5yy/M74wTpPg2nkz
	TXHw1YfjD2rf4Y0N/MgdExiedA2Bwfoww4On+x66GWmeMjxKHkM5mmDi7brhKCxKGrBNTRH9AYE
	HUrDMaS8lgyJp0uxvhV34ViFK24Wli2xjh4rQ9rmmQJM+xJ3jZlv/5A4UYMqw95GNKDbuYm+q2i
	h74OYq7cdPtsEAeUUMklAEni1S3XKCPewba4C/BGffPbb/+Ajt4N2ZWsFCDedsTnqzTHs++AXm2
	DRHP7XFmE9h3FwVv2Zsao6RUEmllDHa82+l3x3afiXt64b0ud0+A4A18BV74UqvOXleduEo/ROx
	3XIa5cw5q+JaWwj82egi8EghBD8QhJS0gzAwoe/V9+oL6Ll6Y+GdE+f6Tcc/97f95oVXExTh/E5
	LPkhlAg8XXyYFDnToTuiqZ/m082HtSyjh7hvNmygXxVLbVpx1Unq+5fg9d+ImH6AOrqsT89mDOq
	9SjVjtMacmeUshrisKsINTygeP8m1TOaJJueFZvhO0VlRo7fJG6NvA3euYbZYJ0Ut00QbpxWOxG
	MZUuvEEaptfLAi1mP2FGk++0rDtrnxQnWvLelic4E95BwoBkJg==
X-Received: by 2002:a05:693c:88c3:20b0:372:32a1:b384 with SMTP id 5a478bee46e88-387521f7793mr10102517eec.33.1796625710155;
        Sun, 06 Dec 2026 22:41:50 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm36889269eec.6.2026.12.06.22.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:41:49 -0800 (PST)
Date: Mon, 7 Dec 2026 12:11:46 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, rafael@kernel.org,
	krzk@kernel.org, peter.griffin@linaro.org, alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] cpufreq: s5pv210: Release clock references on policy exit
Message-ID: <axZVKmhY29-IA_R4@vireshk-B250M-D3H>
References: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
 <7558cfe3-a64a-4dd5-a88a-ae2794832b69@oss.qualcomm.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7558cfe3-a64a-4dd5-a88a-ae2794832b69@oss.qualcomm.com>

On 04-12-26, 15:12, Zhongqiu Han wrote:
> On 12/3/2026 9:06 PM, Tian Xuechen wrote:
> > s5pv210_cpu_init() acquires references to armclk, sclk_dmc0 and
> > hclk_msys, and releases them if initialization fails. If initialization
> > succeeds but cpufreq_add_dev_interface() then fails, the core tears down
> 
> Small nit: cpufreq_add_dev_interface() is only one of the failure
> points. If ->init() succeeds but a later step in cpufreq_policy_online()
> fails, the core calls ->exit() to undo it.

Fixed and Applied. Thanks.

-- 
viresh
