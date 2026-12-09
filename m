Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801667;
	b=FD/nnTSz31+qzm/WCMiu92DW5MOXdjvbWf7lH6oOKPy4ovvjoQpISA6gwW6L4++1cB/Y
	 bF5G/6xwLbQmNLUjGNXx67oODTjnalVR/9yGFqaD+qLw7tjzRk8OEU9Qr1i79+RGZyBhj
	 15NBsbiIDVHq7amLe4iG9TNGrU3yPQsmZ8jzvO7aIlBi1Q98P0dJ2e8ARoqDk2oSBfmJQ
	 i07kyTwv7HD9soAVpbBZlhHmdkZuQTai2WqoGiHWW2vABoF6/prB6ZVd3HoD7YBS/LD64
	 QegyVd/U7DJdxk4FhgqwkizTNYnDsAAIjNybNlUPPcksmu9NZLgv121lvauuy2lbrzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801667;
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
	bh=B2eCGMQG5jSRU8Zz/UqxJo1PqVH2y4BAC/zrjUv7crI=;
	b=y/QRlGknagGArgB8yx1rIUFy9vP+GRqn5zsq07WEeYLPYARqkqSRtN2cWtB2+Ti6ZfYL
	 298MKlXJ6myleaimlfNXVKBp1Zkq5T9FblMR5CmcBKKZZjGaGm4Nt3HaOBfz8WsJm9bqX
	 XaYl4ZeUThs2pyVuG6hv0uC4nsI4gVPw46fP5iHgjRPR3G+/3rTUV5iPNdFIluR/8cWYx
	 HRyzQQdlv0Q4l3f+UXenvyDZw9bqLCkad4yAM8MsgltICH+vGaX3WW2niyhtNMGqXJu6e
	 j72T+Hv0PrDwMnL6oPYC97IjMJJT4/Mz3cLfTlNSDdEDU1G/I5r5dDnslYSe4Yoc89Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=dbNzCThJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.7
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010007.outbound.protection.outlook.com [52.101.69.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747AC606A335;
	Wed,  9 Dec 2026 07:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747AC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=dbNzCThJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VkZ52F42dcx58MCSjtkd9qQGbMSgYRTD+5jzhJwv8hgLPdI+5OaUhacGlSgh2dbW2Oof03q84uRTGGbOOhoVKUnJ4XnaxgTLSZO/9K5Do7xXabISRiFPE0HQZP813V2+Av1EFpwYkrcWBODn3xgsLvt/uZo0e/GX4Arw4uE9OwG7ekX3PHIiTdAKJIXsMdhlFEnHvr7GZamGWcC/5bHqB2cDcSq6k2wS8M+bM7eZxD4jdSWqP/n2hIlfcOA0L0uEfPJ2zIio5OuoVXfZ8g1BTiZLl/dgJy790Bo2g6TfY7HW6mmDzqfPv9/DSEzjsetI4Gd1rs6X580nIQwm/kxB4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B2eCGMQG5jSRU8Zz/UqxJo1PqVH2y4BAC/zrjUv7crI=;
 b=w7nDWR5uMkYuLyKmylfUdot1sHJzF6xOAxdedoi1TG8P+20xGvsZ6zQwpF2Q1MxusHnYF9FkpZ1FjVxF0uA+STfgt936OgZK11X9q29c9iXVnWkMG5CC6f2/FUJKlmkxw0OWZzbZQv2HZVbWHfQvXeMs4UFjU921FLZt1Ll6/Vs9T/cy6zRzF8DYLdXVeI0CQqqmwxHiYEtGWAUWfu2Vlpj7WYbimdIDinBx2iANNNVHBMg3l7veZEYbGKS7y2lqZdrEUryEFyCi4oZm3xf5ld1hDbauhAyGoV7m7Dr/Ic3mOYu2UyVYLaao1sh2LQ0kXGySBDG+TZ2RhuGKkivH5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B2eCGMQG5jSRU8Zz/UqxJo1PqVH2y4BAC/zrjUv7crI=;
 b=dbNzCThJekV1/BmjW39pKc8uGxuy4ciaesV5nJD19e2t9A8/clCJNvgL2IWGRcppchIpXA/JhedvuUX4cYcT2+6J7oNXnzJYYFWlzj8vRg1dRrqV8kiio6QXIK5OAiVUgsqD8ESxSAyVG/wUMPXfVswB6jPkaXwUymgBKNSPrys=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AM9PR02MB6578.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:23 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:23 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:07 +0100
Subject: [PATCH v2 04/22] ARM: dts: samsung: exynos3250: sort properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-4-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10834; i=henrik@grimler.se;
 h=from:subject:message-id; bh=IHK/MOx17IzY9TeumvxQ2eoWCwgdy3BCgX8HJrdUkWA=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRU5y6r8Zr1eKBlVNm1QFsXOUfTVjwLvSAoR
 xMuTtGcpBCJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEVAAKCRCwB25JC3Fh
 a+45B/40FIBXMqpl29bvpXY2jYr8GPKmGpjEYRHK+EEm4Z/ljAOXTb9+WfqdoFHmUlipGJZktWX
 9e0l9SJiRx/ot9J65IEYU8aa8ZRPnrkriNU2u0vbFaAu62JmDy4fZ+v1mqiHLwK2CNF/Xhq/2wx
 NSVMBNbN+DaCVXTB64Uwt33u4eOOxia+6D0EAsvYmWgVQtTG7Y/XdKVkjQdZX5g33SnYhRZwaXH
 r6XnnOvVJQnCVVOXw4LRsZ6iDvvdgTKeRHhsF+2B1/NHLuTE2axAIY8PNSLFS276/a6pRJI39mm
 tdbj+0dxnDnHxhc1h4HK4Gk4bBIOFoMEij4rdpbIhyWXnzcY
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0108.SWEP280.PROD.OUTLOOK.COM (2603:10a6:190:9::9)
 To PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AM9PR02MB6578:EE_
X-MS-PublicTrafficType: Email
client-request-id: 22393481-e348-4f93-ac47-242f85f4e23a
request-id: d84725eb-7f5a-4ea2-49e6-08df55c6d85e
X-MS-Office365-Filtering-Correlation-Id: d84725eb-7f5a-4ea2-49e6-08df55c6d85e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|23010399003|1800799024|376014|22082099003|10067099003|261022105027099003|261021135927099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|18002099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	OpWWg3uue5uBbGQbAMOF0tIl8OONkRJAYEiNqwV9pLOM5rAUJj7IjVnWOB6QcL8W1ezZNv+ZLTcK16yr65NToD0xmtE+R+QbBN6wcQ7ZJFQXojSjvcGCd/xUM2wXpKDdBOtHWijsFxGbPg9IumY3Wx6PTTOJUN97cqzQJf0MZCQ4gWGANPh5ctuzoSTleWp9BDPg8S08UXsG2K02TDYqM6JyeGZmA+uE/nQabjnDHryiuTsL7g0wMJaYyii7h8pOMSoWW/h6U8hemWmSxodicbbhs1Vm7YeUxlq00YMEgBhXSibEh0/00XrOhzo2Xj1V0lNovNOYJcrA8maxvI/zL8Xe4CHaCRyeRFJWJQ1QXC1uRzQ/6KKTJgbbbYz74fzZQOwsKDWq09B133C+kfgfhJlYiJDJpvS7hFsXPwfx04xww8Sh3yhdjOizGnKS04rUEiY/xjIPM+csPJtvl8IYEaTvMpgGCA2dD042H5wly2MHtPVPTQyqr0SrHdc/O+x9RQwCEWWmWzawmZLz8p8eLfJ1vwomTq9BkyWG5ASp9M5sECTPyZu4tcErdOqcmCgJ2uR7tLIO1z7ePgvDfqtrjZECSIJ1beF9TMDOjZdYOHI06ZqbTuemtP/+8sG9gH9W90Huzn2FDrOoX9xoo0Shd4ms6I/Mnmhg4M6pFxaC+Og=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(261022105027099003)(261021135927099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VmdwajRROFVHNE9rS00vWjdYRVVYa09uQ0hPNWZHVUNSclFEczFUWWJ6UkZZ?=
 =?utf-8?B?MWdTWXJLYkFxTDN5TnVmdlgzYmZnZjNOUnU5cDdqK3o5djFpMzdaTXNFUysz?=
 =?utf-8?B?UGJPelZNMWFNZUlXZnE4M25YUExOT1VrK1VoN2JVTkxIa1pyWnRscmluYlEy?=
 =?utf-8?B?TGwzV1FZeDVjQWhlYUtiSWxUa2ZiaUl2MEMrRU5ub3AyMCtTKzdFVWhiemI1?=
 =?utf-8?B?YTl0WFZQMUlvQ2doQ1R5WWRFblI1SHBjY0YrU2NsdGp2OFd4NjZvcG9zS3VP?=
 =?utf-8?B?OCs1L1RKWjFDRUtHNXR6bjQrM1dMTzl2dHZCV1ZYcmdvaTVZbzRiU2tqZEdT?=
 =?utf-8?B?ZlFLeTVWTWpMWlFxRjBvS25NWTZLQnp2TTdzdHhySzlqYWpnYzN6Smw5T0U2?=
 =?utf-8?B?TGRyeGJrdkN1Y2hxRDhrK2Zld3N3N2c0T2FyRXJiK1o2QWtPbTRGdFRnTU1B?=
 =?utf-8?B?Y2RGWkwwVDQ1UDg4Q25mb0Q1ZTlaWUQzR1ZON0kyeHNpU1I4aEorRE1lL1Yx?=
 =?utf-8?B?amsvQjUzaEtzZjRrWFVINWZuM2ZTUHY5bS9nYmV5MGI4YStLS2l1ZGdUZGU0?=
 =?utf-8?B?UjNkWFVmWllVMmFTUHV2T2ZTV2VzUURkN3JMS1Jwc3ZLRnliQkVBYlRNZGha?=
 =?utf-8?B?ZHM1elBUYkQrQVpOSkY1ZWRBbENzem5UZ3Q3N1hYbEJIS0dpd3FTYndMNjBT?=
 =?utf-8?B?azAzV21ySU1ia3lNZmZ5eGVLRnhjVEd6S1JhWVRuY1V2NUJOZDNjM25ldWpL?=
 =?utf-8?B?YlpNU2dHZFpWUlRCeFl0blpnRllrT01hd2p4NXROYWZKOWNneUlhdkNPWjFM?=
 =?utf-8?B?U0pKT3JkU2xrNWFjNWMwbHM3b2VjTk9RZE9IeGkydHBMenh3OHJlcVJBakw3?=
 =?utf-8?B?NFMzMjNzd3hsWElBWG90TXpFa2hxUGZabU9qMVMxN0djMzZ4dU41N0RWZ05l?=
 =?utf-8?B?NG5jWnZSdW5uMzhadXlnbVhZK0JhSzl0dUs1bnU1eWZRS2lpOTg3bEhmUWJ4?=
 =?utf-8?B?NHZJT2dCYXhTc041SXJEcGNKMjVubDU3Ym9aZUFFUjBNZUx2bW0xaE1PTm1l?=
 =?utf-8?B?ZEdKY3hORkJLM3c5MFVrYlE5RHVGTnJtTHBKQkRQUVlueDErcGtsYm1IeFpV?=
 =?utf-8?B?SnNrK3NxcDRDL2daWUlTWnZ6VU54MVo4QXdBYXNFdW41ZFNCZTJWbWFpZlI0?=
 =?utf-8?B?VTl3WHc1SEJFVnB4WStQT1VFZFRNMzZWM0RlcENmdWZOVG5VcHg0SEtIdTZV?=
 =?utf-8?B?R01qSWhSKzV0UGFwaTVqRXFGOGxVcm02clJHRmdlQmZuZS9xY0dlSTlGMS9u?=
 =?utf-8?B?Y1hqYjVZWDBrWkluM2FtTSsxbGFXaEJOU0t3UTJNdWd3SVJqVFRWQ3dQWmpl?=
 =?utf-8?B?d0xWM2E4dFNtVEw3VzNzdUNEM1ZIVjJjYmpSdGlYbXFIYVVCcnhNSVppWThL?=
 =?utf-8?B?dHFIK3NQYUVQTzVjc0hvT2lHWHlJT1VBT1ptZkQ2OUJEQStmY25raFNjSUFx?=
 =?utf-8?B?Z05rTkVSUVZzZHl1RXlsWWpqQjRYYldndmlyR29rdnpFRUJkOC8wWFFlM3hn?=
 =?utf-8?B?VmpvS1dtbUZma1NXekV2UzZ2YVJEUm9mZHh4ZVlkY2kzOHdSSjJwYjNiaDl5?=
 =?utf-8?B?V1ZzdjhITy92SmRrblp1UEJlcnRlL09wZXBubkNYU0Q1LzdndzFOOUg4U1pl?=
 =?utf-8?B?YTVoNTRLRVFuRk9zWGFxenJFNC9oQ3hKMzh4b2xQbnJCd00wR2JRSkp2MWQx?=
 =?utf-8?B?OUV5N1lBakZsNDYxY2ZzTUN4Rlp5S3J1Ny9LSmhWbzF5dnNWN2JPUTJTYnlN?=
 =?utf-8?B?RWlCLzN5V0ZJNEgwR0FZUFVvZnJuYlUwL0tGTU9iMEp1dW8zV3dxYlZOVUU1?=
 =?utf-8?B?RjQrNkJtVFpydEdaZ1dQMEZDR3BCT3BBK1pyejBNQm5XZ0dyR01vOWxSZ1RE?=
 =?utf-8?B?RXVmL1ZFckdSdVJodGJ3dlVnTitDLytzZG5nUzBhQkxORk54dGVjRTZ0V1M2?=
 =?utf-8?B?K2xIUWhxZjR1TUpGNVIrSUtrb3dTOG1wdCsyWWRTdW1SK3ZDMlNacW1nRnpt?=
 =?utf-8?B?MkJFWnpoaUthRUNsMUZLbTU4MGZnWGpoaHg2S2dYMWJuaHVhVzV0cTNBeURH?=
 =?utf-8?B?a3p5eGpaMzVpbFF3dXRkUVQ1U1RDNHFlNk9PK2tpWGdJY3U0UEhKZlM5M1ll?=
 =?utf-8?B?b2ttWnZYRjdFL2MyZ2RRUXIxcVBnMUFzNWhKVkI0cVVGTzFJUW5YZTJJQmwz?=
 =?utf-8?B?RUxESUNzSnJEb3RZcmF1YmMrVjFyYjRkUklqQ3V4VXFxTEZvSE15YWZBc2xB?=
 =?utf-8?B?Mm51Q2hsU1N0LzJNWmEwcHAzZXpKbmFmdWI3YnMzOGtBWkhldTFGUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d84725eb-7f5a-4ea2-49e6-08df55c6d85e
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:23.4815
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4stwI4myix9Ad1THDJCkYwd0HPe4GiIwEJalnSCpGH1JCBkmjWzuP38rWcU/vSOWzVPR/t6vgSeX1P67/Nu+dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR02MB6578

compatible and reg should be places first, the vendor prefixed
properties be placed last before status, and the *-names property be
placed after the properties they describe. Fix it up, to make the
nodes easier to follow, and to fix warnings from dt-check-style in
strict mode like:

  samsung/exynos3250.dtsi:382: [property-order] property 'ranges' out of canonical order (should sort before '#size-cells')
  samsung/exynos3250.dtsi:411: [property-order] property 'clock-names' must be placed after 'clocks'

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 88 +++++++++++++++----------------
 1 file changed, 44 insertions(+), 44 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index 393436a90358..7a5467355a53 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -371,16 +371,16 @@ pmu {
 
 	soc: soc {
 		compatible = "simple-bus";
+		ranges;
 		#address-cells = <1>;
 		#size-cells = <1>;
-		ranges;
 
 		sram@2020000 {
 			compatible = "mmio-sram";
 			reg = <0x02020000 0x40000>;
+			ranges = <0 0x02020000 0x40000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
-			ranges = <0 0x02020000 0x40000>;
 
 			smp-sram@0 {
 				compatible = "samsung,exynos4210-sysram";
@@ -409,8 +409,8 @@ pmu_system_controller: system-controller@10020000 {
 			interrupt-controller;
 			#interrupt-cells = <3>;
 			interrupt-parent = <&gic>;
-			clock-names = "clkout8";
 			clocks = <&cmu CLK_FIN_PLL>;
+			clock-names = "clkout8";
 			#clock-cells = <1>;
 
 			mipi_phy: mipi-phy {
@@ -493,12 +493,12 @@ tmu: tmu@100c0000 {
 
 		gic: interrupt-controller@10481000 {
 			compatible = "arm,cortex-a15-gic";
-			#interrupt-cells = <3>;
-			interrupt-controller;
 			reg = <0x10481000 0x1000>,
 			      <0x10482000 0x2000>,
 			      <0x10484000 0x2000>,
 			      <0x10486000 0x2000>;
+			#interrupt-cells = <3>;
+			interrupt-controller;
 			interrupts = <GIC_PPI 9
 				      (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 		};
@@ -555,8 +555,8 @@ sysmmu_jpeg: sysmmu@11a60000 {
 			compatible = "samsung,exynos-sysmmu";
 			reg = <0x11a60000 0x1000>;
 			interrupts = <GIC_SPI 156 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "sysmmu", "master";
 			clocks = <&cmu CLK_SMMUJPEG>, <&cmu CLK_JPEG>;
+			clock-names = "sysmmu", "master";
 			power-domains = <&pd_cam>;
 			#iommu-cells = <0>;
 		};
@@ -564,10 +564,10 @@ sysmmu_jpeg: sysmmu@11a60000 {
 		fimd: fimd@11c00000 {
 			compatible = "samsung,exynos3250-fimd";
 			reg = <0x11c00000 0x30000>;
-			interrupt-names = "fifo", "vsync", "lcd_sys";
 			interrupts = <GIC_SPI 84 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "fifo", "vsync", "lcd_sys";
 			clocks = <&cmu CLK_SCLK_FIMD0>, <&cmu CLK_FIMD0>;
 			clock-names = "sclk_fimd", "fimd";
 			power-domains = <&pd_lcd0>;
@@ -581,7 +581,6 @@ dsi_0: dsi@11c80000 {
 			compatible = "samsung,exynos3250-mipi-dsi";
 			reg = <0x11c80000 0x10000>;
 			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH>;
-			samsung,phy-type = <0>;
 			power-domains = <&pd_lcd0>;
 			phys = <&mipi_phy 1>;
 			phy-names = "dsim";
@@ -589,6 +588,7 @@ dsi_0: dsi@11c80000 {
 			clock-names = "bus_clk", "pll_clk";
 			#address-cells = <1>;
 			#size-cells = <0>;
+			samsung,phy-type = <0>;
 
 			status = "disabled";
 		};
@@ -597,8 +597,8 @@ sysmmu_fimd0: sysmmu@11e20000 {
 			compatible = "samsung,exynos-sysmmu";
 			reg = <0x11e20000 0x1000>;
 			interrupts = <GIC_SPI 80 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "sysmmu", "master";
 			clocks = <&cmu CLK_SMMUFIMD0>, <&cmu CLK_FIMD0>;
+			clock-names = "sysmmu", "master";
 			power-domains = <&pd_lcd0>;
 			#iommu-cells = <0>;
 		};
@@ -657,10 +657,10 @@ mshc_2: mmc@12530000 {
 		exynos_usbphy: usb-phy@125b0000 {
 			compatible = "samsung,exynos3250-usb2-phy";
 			reg = <0x125b0000 0x100>;
-			samsung,pmureg-phandle = <&pmu_system_controller>;
 			clocks = <&cmu CLK_USBOTG>, <&cmu CLK_SCLK_UPLL>;
 			clock-names = "phy", "ref";
 			#phy-cells = <1>;
+			samsung,pmureg-phandle = <&pmu_system_controller>;
 
 			status = "disabled";
 		};
@@ -687,8 +687,8 @@ adc: adc@126c0000 {
 			compatible = "samsung,exynos3250-adc";
 			reg = <0x126c0000 0x100>;
 			interrupts = <GIC_SPI 137 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "adc", "sclk";
 			clocks = <&cmu CLK_TSADC>, <&cmu CLK_SCLK_TSADC>;
+			clock-names = "adc", "sclk";
 			#io-channel-cells = <1>;
 			samsung,syscon-phandle = <&pmu_system_controller>;
 
@@ -733,8 +733,8 @@ mfc: codec@13400000 {
 			compatible = "samsung,exynos3250-mfc", "samsung,mfc-v7";
 			reg = <0x13400000 0x10000>;
 			interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "mfc", "sclk_mfc";
 			clocks = <&cmu CLK_MFC>, <&cmu CLK_SCLK_MFC>;
+			clock-names = "mfc", "sclk_mfc";
 			power-domains = <&pd_mfc>;
 			iommus = <&sysmmu_mfc>;
 		};
@@ -743,8 +743,8 @@ sysmmu_mfc: sysmmu@13620000 {
 			compatible = "samsung,exynos-sysmmu";
 			reg = <0x13620000 0x1000>;
 			interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "sysmmu", "master";
 			clocks = <&cmu CLK_SMMUMFC_L>, <&cmu CLK_MFC>;
+			clock-names = "sysmmu", "master";
 			power-domains = <&pd_mfc>;
 			#iommu-cells = <0>;
 		};
@@ -755,8 +755,8 @@ serial_0: serial@13800000 {
 			interrupts = <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_UART0>, <&cmu CLK_SCLK_UART0>;
 			clock-names = "uart", "clk_uart_baud0";
-			pinctrl-names = "default";
 			pinctrl-0 = <&uart0_data &uart0_fctl>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
@@ -767,8 +767,8 @@ serial_1: serial@13810000 {
 			interrupts = <GIC_SPI 110 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_UART1>, <&cmu CLK_SCLK_UART1>;
 			clock-names = "uart", "clk_uart_baud0";
-			pinctrl-names = "default";
 			pinctrl-0 = <&uart1_data>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
@@ -779,120 +779,120 @@ serial_2: serial@13820000 {
 			interrupts = <GIC_SPI 111 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_UART2>, <&cmu CLK_SCLK_UART2>;
 			clock-names = "uart", "clk_uart_baud0";
-			pinctrl-names = "default";
 			pinctrl-0 = <&uart2_data>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_0: i2c@13860000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x13860000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 113 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C0>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c0_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_1: i2c@13870000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x13870000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C1>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c1_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_2: i2c@13880000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x13880000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 115 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C2>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c2_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_3: i2c@13890000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x13890000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 116 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C3>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c3_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_4: i2c@138a0000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x138a0000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 117 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C4>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c4_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_5: i2c@138b0000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x138b0000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C5>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c5_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_6: i2c@138c0000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x138c0000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 119 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C6>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c6_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_7: i2c@138d0000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x138d0000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C7>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c7_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
@@ -907,10 +907,10 @@ spi_0: spi@13920000 {
 			#size-cells = <0>;
 			clocks = <&cmu CLK_SPI0>, <&cmu CLK_SCLK_SPI0>;
 			clock-names = "spi", "spi_busclk0";
-			samsung,spi-src-clk = <0>;
-			pinctrl-names = "default";
 			pinctrl-0 = <&spi0_bus>;
+			pinctrl-names = "default";
 			fifo-depth = <256>;
+			samsung,spi-src-clk = <0>;
 
 			status = "disabled";
 		};
@@ -925,10 +925,10 @@ spi_1: spi@13930000 {
 			#size-cells = <0>;
 			clocks = <&cmu CLK_SPI1>, <&cmu CLK_SCLK_SPI1>;
 			clock-names = "spi", "spi_busclk0";
-			samsung,spi-src-clk = <0>;
-			pinctrl-names = "default";
 			pinctrl-0 = <&spi1_bus>;
+			pinctrl-names = "default";
 			fifo-depth = <64>;
+			samsung,spi-src-clk = <0>;
 
 			status = "disabled";
 		};

-- 
2.43.0

