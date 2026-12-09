Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801683;
	b=qYNtmkfGw09ZlVTBFB2xP6KXCYtij13GgfwZkNybPZwpgSgK1uB8tl599dVKsOWeHu74
	 qcP9mNqUH//TLFNLZ6Nq+w4hAujcGb59fV+QFM/EYzMdvUTIeVSxLn/6Yuk+CbThySxnw
	 MJXWJacW3nXOtsSGhTJ6nh6rGd2LKxpUYt7CbLi30577CkaPCozjHoQnHV6etPc0PajVS
	 A/IwI58MF3/HGVONpdzlB3TN143Y2T+lgmf3WJaAMyVVeAg8gtNmE+xAwEksTdx4BC3Cb
	 tyO1UgQhGisv53Bk+zSXmZdlc5m5NoSKUxzOKeVYrQ/4vRYBqIwQ+FqQmdtnYvUAZpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801683;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
	b=3laBj/EjsKx0yiGuktOrmAIi28E9is/la8bCvECsX+qVe2Vllup0CvC1mrlbSJsD2cId
	 wrgur9MLdPARuvL3BdNeiZw3o2F3/NzFCWYwUhysvpEO4VNmGeOPPUWUBaoVQcR15GU3C
	 jDyuOAjrLnyNQXUXiaF7qS5EFw4DrB09jqtQjQRFT4jbDkpCcVp+7Uni/uu/OklfDYaVn
	 t5TTgJcFTFCCF1q+dMUZQmHhKlSbdc1AYa1WFiZ70xhMTHy3Z/wU6RS5soz8XYC7QKtyE
	 8xqfhcEzZEA135KRq/xWx4+DsbHRbNk21jHYIE6073YX1NbHkrWFpMu5cJsdgdhSuzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=YXXn1eTW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.66
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010066.outbound.protection.outlook.com [52.101.84.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C00F60A5BE2;
	Wed,  9 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C00F60A5BE2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=YXXn1eTW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x4u89jjmUk8oaOuGgi+PVRwfJQBUykE9YXF1zkkqQjsCFDIcX/+HREiD6inKbaEAXGMDjdcpUQ9MlvNr4MOcdLQYx8LNsfDikZBDz14wZHvhTm/7An6QtC9TsDclDDCYv52NYy0YKLNzXMELuOg8W9pWW7Ju/pJvgF5eIVEhXRbGo28eC2vyC0Fmqnlquuq9hzGm0NH6BUAQ4q44flz7bxQWxqAUs8i1E+2oDHRVyHet2vNEg2OYkL8WpE/jM07FIZGa31Em7IjQoiwpxmluNIKa6WgrYyW4VWKO99v3oTbB6jNsAVf1OOQSk7CJJjXav0stIiJ6P3lv15VKV3pKdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
 b=TuDFdcxjCE0uNcDeupYar6PvRUrZPQplBWlZ4nxcGbGoBh3pAdisJnR8/LvilWFBqbJSmv9mZLCEOUU5SGboX4aaM9pvEOFYHwl5Hx31Br7FyuGi0gMvEy+RnrF8citsJC8CeA+jFq37IMtoeGbLFKJi977wytdoypkeKdck/vaWLH+52QH+tTCTlpIfgNelpPOdqN+Z/b2YEtiHDENY5ZbAW0GQ2njveLH1S217EFtuDqE5LqHG/mXhpDvdcu7oJhbt93rphHpC+vkQO1H1J+4dsbNqN5jhV+g9InqVfKsEN3rPALt1lUDXwRMJAahZ04p9nKTDUMSGnXHbuEfF7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
 b=YXXn1eTWreWT71bugJJ4xhw7iTiuHwzjhlxuIL9PeBk0W+7Lcj1L8yWEB1lXFYCImQYwdNSy7QAki/jiPDF9YtjsMmzdTJ1LxZKKVY5rjHQl/T8Sgh6B2SMMiWnOPgilYO+zGSFnCZMb7bi1BU5b9Z3Q4hjwrhZJz9sGLKMcQhA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AS8PR02MB10242.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:34:37 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:37 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:17 +0100
Subject: [PATCH v2 14/22] ARM: dts: samsung: exynos3250-artik5: fix
 multiline and comment spacing
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-14-7c2183eddaed@grimler.se>
References: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
In-Reply-To: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=henrik@grimler.se;
 h=from:subject:message-id; bh=MfzoInhWGOy5Xh27p/IPtXP3LxmiDBf3/wg7nw0I2E8=;
 b=kA0DAAoBsAduSQtxYWsByyZiAGsZBGegLJXQtLtS049l8h75bMUHWEuq7B+qbYiOe1a7YAby7
 IkBMwQAAQoAHRYhBCx/Ka6XiR9kGanizbAHbkkLcWFrBQJrGQRnAAoJELAHbkkLcWFrN6IH+QHH
 9MmkHQ12IT+qfDe+iGL1a1JOLhbhWPo5rh3EqGMoz2mitNhGWltcEVoCum3jIoVxkM9N9+LsoqX
 ReOqXUIjTJrRyFfSNE8ozoR9YZrTcj3ki30nZnsfhiexR36seM+ht4WPGL/lMTwWog5wMe6UKu0
 fRLEDMWi75JJvHZ0N+/xAwNwzdapEBiVQQpjOskGF4lQUjppczqew4l8GUfkAGYDFElBSV6BioN
 Zo+ykkTU9Pus3rmoVZQxVbid9iFk7+K1HrwGIVoCWlsGApcET5/2tcbRs+aFyI3uE2o8sUKRBJb
 uVuWrVEdudtAf9oesaLO/1zsruG7uqw+0kqM4G8=
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0092.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:9::22) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AS8PR02MB10242:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3f86c0a1-bfb9-45d6-8fad-985daaf13783
request-id: aa59b0aa-2c79-4d8f-2b0d-08df55c6e080
X-MS-Office365-Filtering-Correlation-Id: aa59b0aa-2c79-4d8f-2b0d-08df55c6e080
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|261021121427099003|261021123027099003|3023799007|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dLJg0uYpXBbh2tuhJGvM37vgTxx7LF4qrP61fnrGj+V6g212AvVUS6BATdQmOsLGCJu88gH4mmONvINURzUu7NLYgjPtPVRP7ivh+0exSyuLDoUFde+S07CRQnRgD4N5DXjAITQBFZ4DZo22N8Tu+9JUnSAJjmYPaDtZRuqMIaixx0GW3w+S3lETmQOpgRQQb0MnV+FSUNKF8XzcdghcAgPUgJEm6+LBMzVQ/aiYX5avTkCU36PFsjAjOEtcZuX032Gp6kokD2lDdtkITwjxKHn/WxPw2SDaSLQ9+keWdLcwf3EqaEkPy92FxkZjJZnV3JY9uFLQl6T0O9jb6yOXDgc03c/fD3+pOePoQiMWHZmM0KUngsmDuspMoP7xw8vX/vLmoBIxITYYm+txMheJQzgotIAmrNYbJCekXoygoo73MQ22T2XTsqiLCi+EU6VuS1HmzTT4SJr0hVk3C7RYL6ZKPq32vPjcRKqh8tz3geW0OnJ8l9Z/EUZ4GckGTizkhqNhpowJgdHvXSL/cUtSnCXdjtzgeAyJYsS0xdWKqa1Mo2KyEN6cOo0dHpJAfDatiM2JQnsLAP5vkNKLd7Ozj0N2JAPALuTdnkmbYOTuiAY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(261021121427099003)(261021123027099003)(3023799007)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L1E1bVZpZ0J1SU43OTQzT2RjTlgvN3RzTy9QbUUwYnc5bDJOanA1SEltZTNx?=
 =?utf-8?B?a0VHa2ZJaVNJeXJncG1LNjcrQWhmKzFsYjdIZjRrWHZTTkNhemJsUHRGUlNO?=
 =?utf-8?B?MERuZEdJMWZuTy9IMHFnMEVDcEgvMmlKT0ZHakhzV2d6Z011VzlVRVNGMEJE?=
 =?utf-8?B?a2pCY0VXb1E0TEQ5eU1sdUVoYjV3cE1FOHE4MDdhQmREalUwaE81VlEyNE45?=
 =?utf-8?B?UzN6NHF2NStCQ0Q0bHVkZ2VTREtZV3FMNTh1ZnlBMEE1U2MrYitkeVdxK09h?=
 =?utf-8?B?cENkd0hXQzdyQjZYNUs4K1p4TWJUb2o1U2xob09jdTNjVEwxNWJSeTVJRVpU?=
 =?utf-8?B?VUF5aGk2MGxpVGFpZmJ1ZWluMEpiQ2huZEdTcGhvTzhsVGZvQ2NuNUFXbWJG?=
 =?utf-8?B?ZVFtZ003aElhUkZQWm1ya0FReGM5dHA2WEo2dEJtYVAvSzV0QTNsWTQ4dFg5?=
 =?utf-8?B?QlljRHlVdC9QVm4wbC9Wb3lUdi9uVjBSRkFaZXJ1dUdBMWpoUmYxbTNiMWMv?=
 =?utf-8?B?QnVUcDdZaURySmtGVFp5NWJxcGNCOEo3TzRXQWZlSnh4RVJEeUY2dmk0RlNQ?=
 =?utf-8?B?TG9GQW1QUVpBZUZGM3h3YUE5aG9pZTNXOURiT1ZMK0ZwZGF1Q1ZsT01VRVU3?=
 =?utf-8?B?b1EzUmVKeTgrT0dOZDNGWlphYXcybG1iU0xPc0gzKzhCMEhicVhkV3pCQWNk?=
 =?utf-8?B?c1VqblpyMXJRY2N6U3FGNnZ5MWRsY25CS2s4N3hvbFhLOExSYW9PbHVScEQv?=
 =?utf-8?B?YjJnaS9sYkNmNlFtaG5YTE5BRHFtNlZYS0RBaEZJbHoxU3BZd3lIMGNwQXph?=
 =?utf-8?B?OUtmUHdnZUFyQ0M3YmZ1L2NsRzlmMzJhZ0lnWE5MYU8yQTJOVGk5WHJSTyt6?=
 =?utf-8?B?N2I5NW5NS0I2elA2UXNaekIxa0NoOW1LbFlCMmFCQVprbFAzYkpCQjlzUWtJ?=
 =?utf-8?B?UDNHOFd5WnNqOFA3elJVY0QyMytqVVRSbTBVV0ZJckYvNzNwalVjemlxelY5?=
 =?utf-8?B?UzlEbTNYc0QzVGFYYVo4NUMzbVV4eVlFcGVSL3U5cXBwKzVyUVFSays3OHky?=
 =?utf-8?B?SlpxcGZ1RldNU042ZHdBYW11OEJUMTduM3AzWCtsdUZtVVdKeG9PZGc2UWZh?=
 =?utf-8?B?ZUthbS9qZTcyaDVabEI5RHNDTlRTMTVJdW5YY09YQlk2RVk2enV1ZzhIZkY3?=
 =?utf-8?B?RDh0cHZLV0V1ZVB6ZzJUcm9kaEFWNHh1cFhQaHQvRW5tKzZyMVNBTkJBYTVC?=
 =?utf-8?B?YXFSRjlQSktDcGtTdVEvTjJLUHVZQzMyd0l2RldObzNWY3Z5SGN0VjdTemVu?=
 =?utf-8?B?bXhKeFdqK0I2RlhYRWJ2R0dYcGl6OGxTTjFYZ3Y5NXRxSEJVcVIyTWtZRW9T?=
 =?utf-8?B?RUwyWjljTzFnSCtzMWhlbTR2amZFLzlqZ2xTbTlSNUc3ZFZIQ1VxZXp1ZVYw?=
 =?utf-8?B?dnNFdG0rR3Z3QXBEZjROc3lWUWs1NUVPeCtDUXI2emJGUHhqRFI0bi9GSVBE?=
 =?utf-8?B?WVpmRHJCQ2lqeGZVMVJyMGI1cDVDa1k3R21Id3UrRTVDRVlxQjJ5VW8za3FT?=
 =?utf-8?B?ZGxMT1l5YzVOYnZUZnZpZWlSS3VzZ0RaK0d2c0g2UmZmVTdVbS90cS9ZV0N4?=
 =?utf-8?B?VjZEMElQNjJYSEhSc2NaOTFEVmJSSEU3cDZiNVlaelBaRWdBZjkrd0NCeGty?=
 =?utf-8?B?OUNzNkZQandKclZLd2dTbWh6WUYrMjhxVFJjYmFmMzRabzFOOW9vdU55c1VU?=
 =?utf-8?B?LzdnekVUcDV1TDdqbHNPZy9aUWx2QlpteDB1R3VVZUVkRVNncERmZXlrSHR2?=
 =?utf-8?B?MDNEOW5qbnRrSEJNYjd0NFk5K0prTE9keUNlVEVESkJicmgxa3NTam90MG05?=
 =?utf-8?B?NXQ0amxsNjJvSWwxdDhsZWNGL05XcjZRSHo4emtOakxpcHZSaU5HdWRPTkZ2?=
 =?utf-8?B?QzdCOTB5dXJWMTBLdTU2dXlOWHZrSSt4T2MyYnN6VVZQdVY5Z0pqN1JVczZC?=
 =?utf-8?B?NDRVYjBlbS9sMzRweVJtcDBlZVM2WEI3cFQ3b21zbW5nYUE1ZXNIZFBKdFBF?=
 =?utf-8?B?N0czSE9EUndLbi9wdWdBV05NUEp0YXI3cUk3WHlrdGpGYXdLMFJJc1oxQ1J5?=
 =?utf-8?B?aU9sV0RzZG9YYm5DQVlkYlNZYkJpVGtOVENkZ0pMTWNYek1DQ2liR2xPbTBO?=
 =?utf-8?B?NzA0WkdKb0NwN1VFaGMwYWJGbHJyWHE3YkJMTzVMMEdOMmd5Sk1KbS9mbWw1?=
 =?utf-8?B?YklTN2JEVENqNUF4VC8yVWgydE9nSnc2VkdqUTAvNmhHWUwySDBqNlRBcnhE?=
 =?utf-8?B?ZWc0b2NSS0dxRkV5KzQ2bGFHQi9XTHZHMzR2S2sxbFhqWkMzcUlPQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa59b0aa-2c79-4d8f-2b0d-08df55c6e080
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:37.0322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Xon83RlAWBpGGLBRe2vhHsFjCtycy/jaskOjZ3JGnS0xXHvT8o7eb80EgzMEFbIzsyTfZA2eIHJv2ar7SSG+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB10242

Align the multiline clock-output-names property to the first ", and
add a missing space in one of the comments. Both issues were found and
fixed by dtfmt: https://codeberg.org/whame/dtfmt

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
index 7b5939cc1d3f..b05ee1acab0e 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
@@ -94,7 +94,7 @@ s2mps14_osc: clocks {
 			compatible = "samsung,s2mps14-clk";
 			#clock-cells = <1>;
 			clock-output-names = "s2mps14_ap", "unused",
-				"s2mps14_bt";
+					     "s2mps14_bt";
 		};
 
 		regulators {
@@ -169,7 +169,7 @@ ldo8_reg: LDO8 {
 			};
 
 			ldo9_reg: LDO9 {
-				/* VDDQ_E86 ~ VDDQ_E105*/
+				/* VDDQ_E86 ~ VDDQ_E105 */
 				regulator-name = "VLDO9_1.2V";
 				regulator-min-microvolt = <1200000>;
 				regulator-max-microvolt = <1200000>;

-- 
2.43.0

