Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632679;
	b=0U0nB5qxKYMgkvBOxouxC6gR8k9fbPvOofQscwgR5pC2d/VmGD98E/X58wargg4AM/vd
	 1ib2LVQfkF1r8hZjxUz0RtFepKbOclt7hXdE3cbbOfM6zSHfOYQYPZXQxvDmfQlnnqX6s
	 G2lWOcedBTpf5bqlJ0pPvn1NvFSwisnhwxCz0iqGC8NLscVl0QJXWpPbzDcfPJFVPnwyo
	 Dn36IgPHjpPJDvChyTn1/m//h1Y/5wfl3HLqsnltJ9ynwp09bi86JzwhCWHagqFYQnEhC
	 cJOmvnneqn1SFoz92Jx8We69SJo+5aHy1xHSzHWEIhKYw9eJtuh3lYTD3ymeE/NekJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632679;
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
	bh=7H1NRI7mPgcEmN9FSPnKUW120X4+YGDC/oqRAytZr7s=;
	b=L4O5rzoI3l9IAqbLaFb9WXz6Zzn3/W4f2NEj7Xga2Ge5Hz/yIg+tRV82wiG+9LhfI8H7
	 kYH+evKMos1XnfzJ6BRmwgEHl1LyibGD9oDHjlyGeabQKpsv+jgauQb+s22hYxpIvyr9V
	 MHxR5DYPPNN+f5y+sXloF51ZDZ6thSyI4dDAS1vOHBIg8WoQQc8enQuSDIa4tLENkx9gx
	 KHd7vJqGHBYYA++GtT4/WjxhZg2wLvV+QQgQQD6DN7NnhO4dOBwwsuRVjW5hzob32wsZZ
	 IOKAbxA25Zu+i9qjFU5MuRh/5BhOReq1o6yQ1oVQZno+GrNBMLR9naP404R1QJcnhHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=S5H9LdH4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.55
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013055.outbound.protection.outlook.com [52.101.72.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D112606A698;
	Mon,  7 Dec 2026 08:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D112606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=S5H9LdH4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZthkHqUhc6+4bipv0fvFt+RqW3pbwagy3gtl0g9UwalgWDy9co4xWoZpQnzUIAyNu1MFuXLeI2HwxAYUpykGII1IUg3MUK7aJ6tlxIn8OnRQd0IsdLRXEXcRptu7/CQlF11RY/bEXdvNCp0LAWq0C3M+84uMH85I0MF/uzlLSsQc874S83nrFjV/G+jm7Kz50aEYJFg9yuvboM1exE9v5L7GB/75Vv4pmVktEOZ50w2N0P5M02XC8i12M1mgfCMiKSPBAELkwaau+MU1wWnopxG4obglwRUr2GvbTrKUSxBxRcMIEXxT0Jd+OvN4CzoR4EPRickLRzcPxjYaRNj/6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7H1NRI7mPgcEmN9FSPnKUW120X4+YGDC/oqRAytZr7s=;
 b=HU/PUCstXrovfAHJJ7eqfPTkmbbfZryrarN+QhCiLNVlV+Icd8of6wKybs4Yzl8te4pa0XNtAFgWBGNbQkXpBudqYhsczfCnmdnNGR8R5XDYtix1yyc5Bwr97m9UyBg9oeu8ZgR+OpvNatWrlMNx/vPNAVf1SJTQWhgnjCdvaPm0Gpdg8lcEnkWx7swDPuBmLkB7ic+k6ZHGwPa7I8+jWXP+WQDpnVO27BNVOvxJml37OGG5ZZXlGl8sP/7uQI7w3dLvVoweRXcTPqNuwkwosZSC7V110kQGKmL77rzQ1DT4BjFrrW7rJvZkeOZ65w5kQ6igEb4b/SIs1sctUaNLAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7H1NRI7mPgcEmN9FSPnKUW120X4+YGDC/oqRAytZr7s=;
 b=S5H9LdH4IW1d8c+qHQ0xxBcNjIizGPpHFiu8qiTUGlVPELy1hZ67UKrM0nNnfbd9zmpFnbMH8z86gVNAssv+s8cyZ1Vz4JxXt7UyecGTaa3Nk1GOrfnzm0zARpkc4zV+MxdzgB2yTylzFVv5ia0V0gUniyfJIZgRMPWtIViK2GM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AS8PR02MB9506.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:37:49 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:37:49 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:16 +0100
Subject: [PATCH 03/22] ARM: dts: samsung: exynos3250: add blank lines to
 nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-3-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11558; i=henrik@grimler.se;
 h=from:subject:message-id; bh=IbItrzymgUDqmwlA3oXwOFsObAbCLTZgE9k2OwH5dM8=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnAZA1XcJeHEvfIEIsGUQcqes8ZLZH087RMcP
 zPJ6BX/zQOJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwGQAKCRCwB25JC3Fh
 a/1gCACOdUaqGFvHVUm4OgZHjbb2SR8LD9r2xsyUVJ71Mw3ZTwQD17ld4aQzCzWtKJCh7Kft3sO
 nl3JUvFeAb7mTNKXXjVbywy2HfaHYLxDl0pdnnYrsIsiiRxLRiQs4idOxz6fZ6CATe6BTr5tW61
 fRGj5iDBMlFyKVj+y5JRoKAnkWXlYNkD05SWSmfyodc8eyA5NnWIir2dQra1glHBbyntELy81nP
 rWJ+lbv9TaiZ6OKGDeO2fziCOooZ3IxVUsh26JVuLCDdiQ7Kp3lL9uXIz1TNW72nuDLkGJyzuhb
 HvUKXQJDUk4LEzW17RGJPVZ5Bt9Unt78dywRujwgHvP2m9JZ
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GV2PEPF0004809D.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::46e) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AS8PR02MB9506:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0cdf4f05-531e-4b0f-92e9-1fe3fa1c87f8
request-id: 368ac3fd-306b-4e51-1497-08df543d5fe0
X-MS-Office365-Filtering-Correlation-Id: 368ac3fd-306b-4e51-1497-08df543d5fe0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	36OzioOHMiuo0lE+R62tQEzCS9fVCyeGvscHV+z17moR8WkNLzA/ULddmH5c+ZiizZMCRz2uxT5AyXRB3snvJQhY4FOFIV5Gl8yB0ixQaNoM94R6ptZ6oBcRDZPK0fDH6Gt8tmLKTIOqcor+lc/MNytDtbopmf0Rm3Nxw37FagvpGCcNGaUeCzNii7Km/sECpECMHCq3uF6LU+X+qi/YIj4ANFL08f+rDvRG78uEY0IGDNJidwXfRNKTNPaCx8gqI+Iy3n5LVRRogHWhvovcqto/i3hHGJ4TGdAQRe2CsFLSpq2GjtWqxygzEQ9jA8qBu9LezweRo4d2slCfUzJJxvTxahZ9dFo79NdVzqbR6QKVUZXD6pCP9aWahyv8YKrcmiKSPoVuZ+6vJa4Y4yKAMVVfedeH3wMIpLWLV3pTAHiMyHtXPXT7wSJ+1nlCg8L3XCelqEMvs4QFpY5oHYW9QOUmRGf7yTj3Qm+G78WSkfmF+I82xKMjhv3CztCwZCEltSor+IHKJpCdKK0RiEzI//cfaLB0iJVRLWtsvM/weNRiED9gbOIFp4DlvIQUA/8bHUbCIj2q7+g6P4vwFJZDyjOtRS/xt66MT6TTqEYyNIijdq2AtgRBC7ICAvm3w+QO5nfielCjNWODzCilIfwbH0flzp6PrVyR76pd8e0u670=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S243MmFqWnNvSGFiejJaOW0rQ0NkOThaU2M0dUxQTjJJNEQycnlmY2IrL0FY?=
 =?utf-8?B?K1c2L1hNWVBoT1dZNlY5OGNsQ0QwODlKanNXa05jUi9sR2tSTU9qNytMMi9h?=
 =?utf-8?B?dk5TM21LaFFuUXE1Rmptb2szNU44VWUySzNvVThIalVxS3VQL2NteWNvbEVV?=
 =?utf-8?B?cDVaQTNqWm5vcXJiekZXYWkrSW83VVV0S0NLSkwvTHZtT3Z2WEhER3dJTENT?=
 =?utf-8?B?TWR4MzYwZnFOenpVNVVNaUtxbFNQOGpzamwwSFFlQ1BlaGwzc0lQRUJjYWYx?=
 =?utf-8?B?L3pFYXcxWGdSSWo5akovekVaTTVFWEtWUHlCM00zeEdUcHJMTlRwYnlZWG9T?=
 =?utf-8?B?am1QNTZqcSswZ0V4dlhVSkRZSmMrUzY3OEFJQkNyRjlCR1F5ZXFpN3Q3TTVB?=
 =?utf-8?B?djdiRzNacVBJSk8xNzB6YThaYVl6ak5DSUI4TlYycmEyMTI0dXQveG9zTU1r?=
 =?utf-8?B?dGFxN0U4TndFNzB2TmgxWUw3cE9vNnpjR0t4NmI3d0pPc3BTdEltRnY4Wlhx?=
 =?utf-8?B?TXQzNDBNY3RIQTVIcmlQN0UrZDB0NWdOeURIc0dPcGNrNzBWKzNDZG5jd1h1?=
 =?utf-8?B?ODgrUFAxQUdab3pySjlaOWlYMW1UMWwvYjJVb2ozVWhqMWZRYm4xRm5CQkNC?=
 =?utf-8?B?SlRnR09mUkNoUkRPamloVW1ENW90VkxsR0VwWHQzcTUwSmsxTWlyYXRQYlVE?=
 =?utf-8?B?THg4b1FCVFh0WnJZM2lMTldNQkZCY0pCRWNoN2ZLSzJzc0lrRkxoNG9kNEZn?=
 =?utf-8?B?RWRLTjVFN1lhcFRma2xtY2pyM0xhbC9qc28wOXJrZHhRd1JKU0p5dWxzeStB?=
 =?utf-8?B?S2dTOUpQVDlKTGh6d05UU2hJOHR3a2dYZElIa0liLzVxenRTRGV3MVo4Q0R1?=
 =?utf-8?B?RG9PWDRzMkNZcWE0NTg2R3lJUldZWFIwNktRK3V2WkZVb0hydjlKSTlsRnVQ?=
 =?utf-8?B?QmU0NG9DSUxkNzQxc2w3Rk1PNjF4V0FTdCtDSml1L0d1UThHMmJTaUdzSm5Z?=
 =?utf-8?B?d3lxSnJTSXJZcWtyK3UrYXpDY2tLSDN6dVljUHA2QjZMZUk1NHBwT1R4VDFo?=
 =?utf-8?B?UXFZQ3dQdGhEb0N0OTBBckY1R3dHUmpPOFhlSlVadEtvTXU1U1lKYlJLNHg5?=
 =?utf-8?B?SEI0SG5aY09pbVBWaGo1TWRJR1FmZEErREdEWUlOZnBMT1RTTVRTZjNERkxk?=
 =?utf-8?B?QW1LWVhqU3YwY1lkaGovS1RnazFWcVNxR0ZGSG03c21NVHJQaTZLRGdROW1w?=
 =?utf-8?B?OGpqbi8zMGphcU5Wdkhxd2pmS2FZVUQxVy8rd1h6eDlmMjVmT0lYaVdYc0d4?=
 =?utf-8?B?U0FOZDQ3ckxOZWJUc0hVS3FlZ2d3L0RaRjZIYVZSMXU2V1BGL2RXQnBGL3Jv?=
 =?utf-8?B?aXNHQ0dyU0trcDVxWFF4TXY3UmtYMWxnSDVjMlN0VUtveThkK1VWeFFZZjIz?=
 =?utf-8?B?ZVVPSEgzQTdJS1p4Z3lrTGp0TjVHRXgvdnh2eFc5d05PU2Y1UThUNTJodlAx?=
 =?utf-8?B?YWlNSjBESGx6TEd5ektLNmpGRE1GMWZqU09Xb1VGY04yK2t5NCs4S2V4MW9x?=
 =?utf-8?B?RUhNdFRTT2xEVFd0NG8rUlNnUEhpcjJ5RDU5MnNMTXlDeTVnWTBQaUhEL2gv?=
 =?utf-8?B?UW0yK1lkNHlXaU5OeEZ3MXhNVzk1alA4UnBpOGZEdUkxd0V3bkh6Yjh4UnV1?=
 =?utf-8?B?M2IwRDIvb0VaZnJXNyswaTMzV0ZBeEFzNERlNmRtRGpGQ3JkSW1XZlgyaVNU?=
 =?utf-8?B?RURhSkwweEVPUzVZVm5BTE5LcFRaRXhYM3Y0QUQyeGZoS0crYUErb2d4SG5T?=
 =?utf-8?B?SFJYUTNXVCtsMWxyTkVmVThNcURWVnRoTlpkTy9mTjQ1eStOY2lieUQzbGNo?=
 =?utf-8?B?Zk1LN3JuTHFIMFA5elZYY05uSXp5dlFrWGsybUdKeDFCMEpzN05vMWJnRVZR?=
 =?utf-8?B?ak9DalVtUHgrL01DQnFwZTlyNSswTzJTYnBJM3REUjJNN2gxSHNGekwyYUFt?=
 =?utf-8?B?cWZOREF4d3YvTFRZMkhHclVGcWJjaHJLbG0wMi9NWnB0MVI5NkRZZThLTjVD?=
 =?utf-8?B?T3QxbmJVMjZYdXRnZlBlYWJiNnNoeXpLek9TdDI0eUhzM043Zk8yUDNyejNa?=
 =?utf-8?B?SEkxNTJxbWNQdCt2UDhCSUJRN3RWMVJsQ0Z0YnJ1MnVyd2hXQngwV0g4ZURM?=
 =?utf-8?B?a3lOTVlxUjFIOWdYUzk5elhWZkVna0Vick8xa3o2WWEzcjBldzZQVnBUNG9J?=
 =?utf-8?B?ZTFaWFZ5TTVzdTZHMkF3aUtwdzJUTFZPMVRxNHpGaXRoTTh1MnhkdnhTWHYx?=
 =?utf-8?B?RzZKS1U5WTVLMWowNFRRVDJ0SzFkQXRwbDV4OVNmSFE5cE45QU5MZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 368ac3fd-306b-4e51-1497-08df543d5fe0
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:37:49.0477
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: scw65CKXd+C0cGnav11n1uIN7GDVVvzYPrEmBglf4/dgD5rSAE3qcdOCDLHn+Ayf6eoVY0qVtKgWmuZsuj9Eyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB9506

The status property should be last and be preceded by a blank line,
and all child nodes should be separated by a blank line. Add where
applicable, to fix warnings from dt-check-style in strict mode like:

  samsung/exynos3250.dtsi:51: [required-blank-lines] "status" must be preceded by a blank line
  samsung/exynos3250.dtsi:60: [required-blank-lines] child node must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 65 +++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index 43e2d179804f..1fde1bd1c386 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -48,6 +48,7 @@ bus_dmc: bus-dmc {
 		clocks = <&cmu_dmc CLK_DIV_DMC>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_dmc_opp_table>;
+
 		status = "disabled";
 
 		bus_dmc_opp_table: opp-table {
@@ -57,18 +58,22 @@ opp-50000000 {
 				opp-hz = /bits/ 64 <50000000>;
 				opp-microvolt = <800000>;
 			};
+
 			opp-100000000 {
 				opp-hz = /bits/ 64 <100000000>;
 				opp-microvolt = <800000>;
 			};
+
 			opp-134000000 {
 				opp-hz = /bits/ 64 <134000000>;
 				opp-microvolt = <800000>;
 			};
+
 			opp-200000000 {
 				opp-hz = /bits/ 64 <200000000>;
 				opp-microvolt = <825000>;
 			};
+
 			opp-400000000 {
 				opp-hz = /bits/ 64 <400000000>;
 				opp-microvolt = <875000>;
@@ -81,6 +86,7 @@ bus_fsys: bus-fsys {
 		clocks = <&cmu CLK_DIV_ACLK_200>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -89,6 +95,7 @@ bus_isp: bus-isp {
 		clocks = <&cmu CLK_DIV_ACLK_266>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_isp_opp_table>;
+
 		status = "disabled";
 
 		bus_isp_opp_table: opp-table {
@@ -97,15 +104,19 @@ bus_isp_opp_table: opp-table {
 			opp-50000000 {
 				opp-hz = /bits/ 64 <50000000>;
 			};
+
 			opp-80000000 {
 				opp-hz = /bits/ 64 <80000000>;
 			};
+
 			opp-100000000 {
 				opp-hz = /bits/ 64 <100000000>;
 			};
+
 			opp-200000000 {
 				opp-hz = /bits/ 64 <200000000>;
 			};
+
 			opp-300000000 {
 				opp-hz = /bits/ 64 <300000000>;
 			};
@@ -117,6 +128,7 @@ bus_lcd0: bus-lcd0 {
 		clocks = <&cmu CLK_DIV_ACLK_160>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -125,6 +137,7 @@ bus_leftbus: bus-leftbus {
 		clocks = <&cmu CLK_DIV_GDL>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -133,6 +146,7 @@ bus_mcuisp: bus-mcuisp {
 		clocks = <&cmu CLK_DIV_ACLK_400_MCUISP>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_mcuisp_opp_table>;
+
 		status = "disabled";
 
 		bus_mcuisp_opp_table: opp-table {
@@ -141,15 +155,19 @@ bus_mcuisp_opp_table: opp-table {
 			opp-50000000 {
 				opp-hz = /bits/ 64 <50000000>;
 			};
+
 			opp-80000000 {
 				opp-hz = /bits/ 64 <80000000>;
 			};
+
 			opp-100000000 {
 				opp-hz = /bits/ 64 <100000000>;
 			};
+
 			opp-200000000 {
 				opp-hz = /bits/ 64 <200000000>;
 			};
+
 			opp-400000000 {
 				opp-hz = /bits/ 64 <400000000>;
 			};
@@ -161,6 +179,7 @@ bus_mfc: bus-mfc {
 		clocks = <&cmu CLK_SCLK_MFC>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -169,6 +188,7 @@ bus_peril: bus-peril {
 		clocks = <&cmu CLK_DIV_ACLK_100>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_peril_opp_table>;
+
 		status = "disabled";
 
 		bus_peril_opp_table: opp-table {
@@ -177,9 +197,11 @@ bus_peril_opp_table: opp-table {
 			opp-50000000 {
 				opp-hz = /bits/ 64 <50000000>;
 			};
+
 			opp-80000000 {
 				opp-hz = /bits/ 64 <80000000>;
 			};
+
 			opp-100000000 {
 				opp-hz = /bits/ 64 <100000000>;
 			};
@@ -191,6 +213,7 @@ bus_rightbus: bus-rightbus {
 		clocks = <&cmu CLK_DIV_GDR>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -203,6 +226,7 @@ cluster0 {
 				core0 {
 					cpu = <&cpu0>;
 				};
+
 				core1 {
 					cpu = <&cpu1>;
 				};
@@ -262,18 +286,22 @@ opp-50000000 {
 			opp-hz = /bits/ 64 <50000000>;
 			opp-microvolt = <900000>;
 		};
+
 		opp-80000000 {
 			opp-hz = /bits/ 64 <80000000>;
 			opp-microvolt = <900000>;
 		};
+
 		opp-100000000 {
 			opp-hz = /bits/ 64 <100000000>;
 			opp-microvolt = <1000000>;
 		};
+
 		opp-134000000 {
 			opp-hz = /bits/ 64 <134000000>;
 			opp-microvolt = <1000000>;
 		};
+
 		opp-200000000 {
 			opp-hz = /bits/ 64 <200000000>;
 			opp-microvolt = <1000000>;
@@ -447,6 +475,7 @@ rtc: rtc@10070000 {
 			interrupts = <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 74 IRQ_TYPE_LEVEL_HIGH>;
 			interrupt-parent = <&pmu_system_controller>;
+
 			status = "disabled";
 		};
 
@@ -457,6 +486,7 @@ tmu: tmu@100c0000 {
 			clocks = <&cmu CLK_TMU_APBIF>;
 			clock-names = "tmu_apbif";
 			#thermal-sensor-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -516,6 +546,7 @@ jpeg: codec@11830000 {
 			assigned-clock-rates = <0>, <150000000>;
 			assigned-clock-parents = <&cmu CLK_DIV_MPLL_PRE>;
 			iommus = <&sysmmu_jpeg>;
+
 			status = "disabled";
 		};
 
@@ -541,6 +572,7 @@ fimd: fimd@11c00000 {
 			power-domains = <&pd_lcd0>;
 			iommus = <&sysmmu_fimd0>;
 			samsung,sysreg = <&sys_reg>;
+
 			status = "disabled";
 		};
 
@@ -556,6 +588,7 @@ dsi_0: dsi@11c80000 {
 			clock-names = "bus_clk", "pll_clk";
 			#address-cells = <1>;
 			#size-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -577,6 +610,7 @@ hsotg: usb@12480000 {
 			clock-names = "otg";
 			phys = <&exynos_usbphy 0>;
 			phy-names = "usb2-phy";
+
 			status = "disabled";
 		};
 
@@ -589,6 +623,7 @@ mshc_0: mmc@12510000 {
 			fifo-depth = <0x80>;
 			#address-cells = <1>;
 			#size-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -601,6 +636,7 @@ mshc_1: mmc@12520000 {
 			fifo-depth = <0x80>;
 			#address-cells = <1>;
 			#size-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -613,6 +649,7 @@ mshc_2: mmc@12530000 {
 			fifo-depth = <0x80>;
 			#address-cells = <1>;
 			#size-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -623,6 +660,7 @@ exynos_usbphy: usb-phy@125b0000 {
 			clocks = <&cmu CLK_USBOTG>, <&cmu CLK_SCLK_UPLL>;
 			clock-names = "phy", "ref";
 			#phy-cells = <1>;
+
 			status = "disabled";
 		};
 
@@ -652,6 +690,7 @@ adc: adc@126c0000 {
 			clocks = <&cmu CLK_TSADC>, <&cmu CLK_SCLK_TSADC>;
 			#io-channel-cells = <1>;
 			samsung,syscon-phandle = <&pmu_system_controller>;
+
 			status = "disabled";
 		};
 
@@ -684,6 +723,7 @@ gpu: gpu@13000000 {
 				 <&cmu CLK_SCLK_G3D>;
 			clock-names = "bus", "core";
 			power-domains = <&pd_g3d>;
+
 			status = "disabled";
 			/* TODO: operating points for DVFS, assigned clock as 134 MHz */
 		};
@@ -716,6 +756,7 @@ serial_0: serial@13800000 {
 			clock-names = "uart", "clk_uart_baud0";
 			pinctrl-names = "default";
 			pinctrl-0 = <&uart0_data &uart0_fctl>;
+
 			status = "disabled";
 		};
 
@@ -727,6 +768,7 @@ serial_1: serial@13810000 {
 			clock-names = "uart", "clk_uart_baud0";
 			pinctrl-names = "default";
 			pinctrl-0 = <&uart1_data>;
+
 			status = "disabled";
 		};
 
@@ -738,6 +780,7 @@ serial_2: serial@13820000 {
 			clock-names = "uart", "clk_uart_baud0";
 			pinctrl-names = "default";
 			pinctrl-0 = <&uart2_data>;
+
 			status = "disabled";
 		};
 
@@ -751,6 +794,7 @@ i2c_0: i2c@13860000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c0_bus>;
+
 			status = "disabled";
 		};
 
@@ -764,6 +808,7 @@ i2c_1: i2c@13870000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c1_bus>;
+
 			status = "disabled";
 		};
 
@@ -777,6 +822,7 @@ i2c_2: i2c@13880000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c2_bus>;
+
 			status = "disabled";
 		};
 
@@ -790,6 +836,7 @@ i2c_3: i2c@13890000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c3_bus>;
+
 			status = "disabled";
 		};
 
@@ -803,6 +850,7 @@ i2c_4: i2c@138a0000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c4_bus>;
+
 			status = "disabled";
 		};
 
@@ -816,6 +864,7 @@ i2c_5: i2c@138b0000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c5_bus>;
+
 			status = "disabled";
 		};
 
@@ -829,6 +878,7 @@ i2c_6: i2c@138c0000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c6_bus>;
+
 			status = "disabled";
 		};
 
@@ -842,6 +892,7 @@ i2c_7: i2c@138d0000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c7_bus>;
+
 			status = "disabled";
 		};
 
@@ -859,6 +910,7 @@ spi_0: spi@13920000 {
 			pinctrl-names = "default";
 			pinctrl-0 = <&spi0_bus>;
 			fifo-depth = <256>;
+
 			status = "disabled";
 		};
 
@@ -876,6 +928,7 @@ spi_1: spi@13930000 {
 			pinctrl-names = "default";
 			pinctrl-0 = <&spi1_bus>;
 			fifo-depth = <64>;
+
 			status = "disabled";
 		};
 
@@ -889,6 +942,7 @@ i2s2: i2s@13970000 {
 			dma-names = "tx", "rx";
 			pinctrl-0 = <&i2s2_bus>;
 			pinctrl-names = "default";
+
 			status = "disabled";
 		};
 
@@ -901,24 +955,28 @@ pwm: pwm@139d0000 {
 				     <GIC_SPI 107 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 108 IRQ_TYPE_LEVEL_HIGH>;
 			#pwm-cells = <3>;
+
 			status = "disabled";
 		};
 
 		ppmu_dmc0: ppmu@106a0000 {
 			compatible = "samsung,exynos-ppmu";
 			reg = <0x106a0000 0x2000>;
+
 			status = "disabled";
 		};
 
 		ppmu_dmc1: ppmu@106b0000 {
 			compatible = "samsung,exynos-ppmu";
 			reg = <0x106b0000 0x2000>;
+
 			status = "disabled";
 		};
 
 		ppmu_cpu: ppmu@106c0000 {
 			compatible = "samsung,exynos-ppmu";
 			reg = <0x106c0000 0x2000>;
+
 			status = "disabled";
 		};
 
@@ -927,6 +985,7 @@ ppmu_rightbus: ppmu@112a0000 {
 			reg = <0x112a0000 0x2000>;
 			clocks = <&cmu CLK_PPMURIGHT>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -935,6 +994,7 @@ ppmu_leftbus: ppmu@116a0000 {
 			reg = <0x116a0000 0x2000>;
 			clocks = <&cmu CLK_PPMULEFT>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -943,6 +1003,7 @@ ppmu_camif: ppmu@11ac0000 {
 			reg = <0x11ac0000 0x2000>;
 			clocks = <&cmu CLK_PPMUCAMIF>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -951,6 +1012,7 @@ ppmu_lcd0: ppmu@11e40000 {
 			reg = <0x11e40000 0x2000>;
 			clocks = <&cmu CLK_PPMULCD0>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -959,6 +1021,7 @@ ppmu_fsys: ppmu@12630000 {
 			reg = <0x12630000 0x2000>;
 			clocks = <&cmu CLK_PPMUFILE>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -967,6 +1030,7 @@ ppmu_g3d: ppmu@13220000 {
 			reg = <0x13220000 0x2000>;
 			clocks = <&cmu CLK_PPMUG3D>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -975,6 +1039,7 @@ ppmu_mfc: ppmu@13660000 {
 			reg = <0x13660000 0x2000>;
 			clocks = <&cmu CLK_PPMUMFC_L>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 	};

-- 
2.43.0

