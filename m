Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A06606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yud5yD/X
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1A2940FE4;
	Wed, 16 Dec 2026 15:20:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LUz1MA3x4f3k; Wed, 16 Dec 2026 15:20:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F045840FBC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797434418;
	b=W8zLl64cPa4s/IRYQyg2ZYMlKd+CspHLdZ7XrAa/ZyuXmEhMiUUlGZ/JbZE5KG8h+wkg
	 qJTT0HEbhLMLa8VygrziJ1rxdW0sD3NeMejmfayCDX9eqPVZ4p4xJppiiz9Ssf6Raao3C
	 h5hehZsrR7mzBsBiIhcNn4KacPY7S1kXQqwHOKdmnc+ggkZm1dRc6CA26/NPOY+v6aU/p
	 zy2V7uYj6Sq05QgfrMXBB5bVaK3S4F6UZLA4QUGKi2kEaj5sMNwOQ8oK6+Okiw8srTD8w
	 HQ0hF/8xHBzgsuZpNNVN/Jir3gQdrIeFfLlqS7Pw6CjoBiJU6ogJ3bU6//lvLLOOepQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797434418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6DQeVYWTeuoYVq6Vg28HcoCbgksAvIvBZaIAIKNGBAM=;
	b=QjK8YrqCrjCGT0LLfXGUQS7xjHJO1Zd6+bAccLL6YbqB5VVJf5xMIjJXlPIQHXWjcTLV
	 vjpbVKoQP93sHdAbAyf5j+ce8TFvU4oN3zgky8qiZ0TjicDKV1n5nwuM6hIBGY3d15RxL
	 aIMFElfiTaZpgOy+bxyUSOz//6wD/zbCbwcUo2UyxV7DiWAIG6KA00rbA09AYSVf3VwwR
	 A/1NdHc1o5SQmBIP42yi6mTfKgN/vD6M8VdD0GVcc3XB4roRs60fbLju7rDShRWloErmD
	 BOSRxq0HWjk71sIC5JttrjkJhnOmfZCjoY+O5Xyfp4eqJ+zS/ImMVoNxu8XtSorcWLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797434418;
	bh=6DQeVYWTeuoYVq6Vg28HcoCbgksAvIvBZaIAIKNGBAM=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yud5yD/XXwDnweD9lc8+3V1073jIlIRNSSaoy+W5JRzZUhjhiUN7C2wiCZvczRT/0
	 95koStQuhc6FNdTTZZRgTtWhUK2dJFpKWTjBNwZlirYEZmkB6MYl4gRbpmJtXtI+81
	 1fWcY63V6SwcJmQz1a1hCHt5121L7LvocDo93ZXLiRuQ+3jWfjWxCT0oXMvXMI0H1Q
	 nrPN2jc/fTT9StTGr+le4YBpdXDoCdUPEVCwshTVT0vRxBAx93fsIxj8VmmlSJQBVv
	 /39sn5diRz4nuoWeCO93H1WrMFCJrJLtjb5BLqpnvnHd8+6FOkt/rmcbsaFVCKkY8O
	 uVFVNFA/XOJkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F045840FBC;
	Wed, 16 Dec 2026 15:20:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 08C922FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E3041405F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H2bqrbvzGBfM for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:20:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4DBDD40150
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4DBDD40150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:12 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11020088.outbound.protection.outlook.com
 [52.101.69.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-83-qpd1QhCYPmKHMDuHFjROaA-1; Wed, 16 Dec 2026 15:20:08 +0000
X-MC-Unique: qpd1QhCYPmKHMDuHFjROaA-1
X-Mimecast-MFC-AGG-ID: qpd1QhCYPmKHMDuHFjROaA_1797434407
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by GV4PR01MB12190.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 15:20:03 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Wed, 16 Dec 2026 15:20:03 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Wed, 16 Dec 2026 16:19:29 +0100
Subject: [PATCH] configs: imx6dl_mamoj: disable SPL_CRYPTO
Message-Id: <20261216-bst-main-mamoj-spl-crypto-v1-1-0f1c8823dc76@data-modul.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMSwrCMBAA0KsMs+5Ak5IiuYq4SOOoU8yHTBSl9
 O6iLt/mbajchBU9bNj4KSolowczAMZbyFcmOaMHtKOdjTUzLdopBcmUQiorab1TbO/aC03uMBl
 n3ehcwAGwNr7I63cfT3/rY1k59m+I+/4BPzYlhn0AAAA=
X-Change-ID: 20261216-bst-main-mamoj-spl-crypto-35831525055a
To: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 u-boot@lists.u-boot-project.org
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Jagan Teki <jagan@amarulasolutions.com>, 
 Raffaele RECALCATI <raffaele.recalcati@bticino.it>, 
 Simone CIANNI <simone.cianni@bticino.it>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Utkarsh Gupta <utkarsh.gupta@nxp.com>, 
 Stefan Bigler <stefan.bigler@securiton.ch>, 
 Heiko Schocher <hs@nabladev.com>, 
 =?utf-8?q?B=C3=B6rge_Str=C3=BCmpfel?= <boerge.struempfel@gmail.com>, 
 Boerge Struempfel <bstruempfel@data-modul.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: FR2P281CA0163.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::6) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|GV4PR01MB12190:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7b4a596b-eebb-414b-8882-85ac1ccf125b
request-id: f9ca555e-00fd-47f2-834d-08df5b880ea9
X-MS-Office365-Filtering-Correlation-Id: f9ca555e-00fd-47f2-834d-08df5b880ea9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|7416014|376014|366016|23010399003|18002099003|55112099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261022075727099003|5023799004|261026140227099003
X-Microsoft-Antispam-Message-Info: P8VD3yOnuAY3/pRecCe9zfIz93XOy5HpjaMhNeaQts81vpcZnEJcn+mZYKI5AARH+lm/WVd1tNsJmIiGyVW5sW3MHbXbbJkEoFpfuKLC9zCQCa/Ly+9ODPwFjpx56Uzl5Elmiu9SJLhg4iobEgOpDtqg7W8jR3zZmnLhDV54uiiF0nATye/qq4sFE7VCYafVvMPrwKQlezWh6LFpLoANO+VgaAa4DoCn+Fn4+QSGqSl2Kg7AmsJ2ccK81DBBJez1n0gHV132MUJ6QzbrlisjJF8vltBuv97DGh2Pc9HF0WscTMsOl3Zom2VEHRZOly6RbjNvvT0UWHnKOdDfN/iwiBydYWKD5HUTN6T90a0Nq3/2fv+d96CQBLxd1QZp9BfDz95n7aE8ixH8uH7S4fnnaPks3y71rMsILObsNEWN8dmB6mx51pkBL404PECie/buLUZicmkFaRVcOQ6nSK3GWxYp/2sigPPm4u+Jl0V9kiwWw8SvAXlL1cA4e0rnoWfSvqG65M7G59jMnX4aFgRdvpQelqw87cfNYyY8BLbOvNV5+tU672jmjSQhhID3F/guiZD6jJDAPeCl5R+jOKV4YtNL+wL0b+29ZUJZ6dmRrV56E5o2eMe6WnIzpr9NkjSe
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(7416014)(376014)(366016)(23010399003)(18002099003)(55112099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022075727099003)(5023799004)(261026140227099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVVhZXUyQ1BYenl3NCt4MVNiOGRzcU90QlY0SVk2TytPd0w3ODdDU0U0YU9k?=
 =?utf-8?B?QWZ6WG92Uy9Rc2NNL3Izd1Y1VTBuQkovY2JBVStHM05POWtJclVDTkE1Vnlu?=
 =?utf-8?B?cHk0djlmaXN2NmRDRFltY2llN201Z2IrTTY2U2Q1akxOMHN2SlFCWFloYnE0?=
 =?utf-8?B?RkRoR043anNGdHRPbEF0TFpYNmVwTjRkRjkyTjFrc1EzcUNQUFhJQlFqbGk4?=
 =?utf-8?B?amVBMFFFTlNQM1RzbGhiRHFEL2dFUFRwNE5IRXFLNHcxMHJZTDVUQ09XN013?=
 =?utf-8?B?SWd5allobUthcElUMlNOSk53NDRCeUxOSzBFajlST2J1MW9ZVkgvdjQ3akp5?=
 =?utf-8?B?U0hhNXVQaG9HOVhGU083ZVRNbnFZcVlRMmJ6T09CR3d0NnMzV1p3ckQ0cjlx?=
 =?utf-8?B?a252cTBWMm1mNVg4djRLbFJNK050M3RQQ3FSeFdHdUh3dmxoL0N1aGZtakQw?=
 =?utf-8?B?b1h2QUQ1NlJRTnZmVjlEbzJVMTBHaXkyYUoxNVM1MWpnUTh1cGdzK1AxUDZH?=
 =?utf-8?B?RFFCTGowU0ZBZVFrVUtHZ0ZKWmU3bjJYRVJkU3p4ZmNaZGdOaFNDV1BtL3RT?=
 =?utf-8?B?aVgyckJJdGJDTEsxOVk0SkF4cTBreDd6eUdYeGxpK0JHOEN4NXVtM1N1ckUy?=
 =?utf-8?B?WjNzeXRkSGpVcUhhbFN4QW0xZHVwL08wU2dGaSt5cm5ZbXNYUmsvcTFhaGxt?=
 =?utf-8?B?MVRnRXc3SDI5UG9tT0tvOS9HYmU4d3ltV1BzMUwzakI4YXlJOXhYbC9sYVhM?=
 =?utf-8?B?TklMMXpWRFlEVEVhWkg4TTNCRU1rRTVVWDJLa2w3cC9Ib3kxY016cW1vbzdU?=
 =?utf-8?B?VFNrOFRzRC9IdzV3S2xnWXFvSGNuTGpldkZrbDBzTHRFN0FXUjl5alIybWNE?=
 =?utf-8?B?UlVQSlpZZHhSYmxrR3FpVmVQNjdIbFYxMitPUEQvQWJRclNDaEVoM2VXSkE3?=
 =?utf-8?B?UGI4WVNsaCtJUTVJd2wwOGZuNHNKRDNZTWRQdFZrUFdKUGkzM1dGSWdESFNK?=
 =?utf-8?B?ZUp6bmxRbmJQbkVMVldySVUySnd4QUtoQ1NvZ1ZHUklnUVgwN1FWTi92eGJP?=
 =?utf-8?B?dE0zTUtaL1RHRlhqT0o5b0U3TjNQYTlWTkhpczZUekpHUzJqK3V6NzA5WG9D?=
 =?utf-8?B?SUdocnFCRjBRMTUvTmFDMHlOWEYwQ1BBYjZGVnJyYWQ5OFlhcXh6cFE3TDM4?=
 =?utf-8?B?Y2ZjejJTb05Ec3FQVzlrV2I5a2p3bTY3ejRCQWtwRTE5UGRJNmpWTzhLbmJl?=
 =?utf-8?B?a3J4SGozWUVOdStBak8vbHlMR2FwZE1tc29uSlRJV21RU2FBNFVLdVROc3M3?=
 =?utf-8?B?UnFPNVFvVzZ2VjdidlhqREFGV2VKZ0dyM0pyaDlVOW1temlaZml4aXhTS0U3?=
 =?utf-8?B?bUV5K1RLbWNIcFdzZzJvSEN0d2M5MnVXVXd1QjFqU2pnbjdvdnRkQWNGa3dy?=
 =?utf-8?B?MjJQUENFT0RXTkZFQ001VWFDOW9FYmcvTGNTbWtyVUcvbFlUbHhTV0lIMDMy?=
 =?utf-8?B?WXdoUkplKzhCOThsdWZJQjVQZUw4bTlYNHNkUlorUTNMVnFxUnRPeGV1dURq?=
 =?utf-8?B?WVlJbEJCOStiRGhlekd1YlNINU5GWnJ2ZmpLUmJXdmMxZWZnTmtWblYwMngw?=
 =?utf-8?B?SjV5d2dFZC9pMzcxTkVVZXF6bHJHV0FWTEFsWHJaN1pDN3gzR0tMd093TXpU?=
 =?utf-8?B?Mi9qcERyc0k1TFJaM0xQZ3hCNDJXaldSL2NtUCtVS1Q3QnA5SmRjMnNTWk9r?=
 =?utf-8?B?a29kZmdIaE5mUTF6Z3FFeHRnOGVwR2ZFWUhxOUwvOGtzWE9ONzlGNGZjL3Bo?=
 =?utf-8?B?VXh6c0xubnZqdG1UU21GNGpBbSsrNDJuTUhxdWtoQXl3UjltVVFtOG5wcTNu?=
 =?utf-8?B?aHZTYzVFN0dLZER3VXhmd1REQjhEbDlzZjdaak0vMjZYUldpYlh5T1I1TW1o?=
 =?utf-8?B?SW1lOWFJa1BjbGw4dDgxbm4wWnFZcjBVZ0R0WjRvUm81T1QzcjZpMkpXWUNT?=
 =?utf-8?B?NW9HZ3VEOHFESStrMG9rbTUvVEFkdDZrMkNGUUNmUmM0SzBaT2dsbDE2ODVh?=
 =?utf-8?B?a2Q4d0lUYXFNNGUrN09kQ1lHaEg1cnRYZjY5cmhPMEFVTzdBbjJiMU1Mazh5?=
 =?utf-8?B?UFRJdWNkOGRJQW4ycnNaNUpaL0lqNmJUSnk1aVFjdU5WdCtBSlVHaTQxL2dw?=
 =?utf-8?B?U1ZNWG5ZUUtPczY5STdzd0NqcGgxbkd3bGc4YUtZS05TUDBISDRoZ3dHRE80?=
 =?utf-8?B?aEEva2FhVkkyRXFpOW5Mb1RCMm1oUThPd3l4bk9FM1ZPayt2dkZrcTNCRExz?=
 =?utf-8?B?S3FKVi9WTXYrWmw2aDhsTWJkOSt4RFpObVgyYmxKYkZLZ3ZlVVdjcE03YWpO?=
 =?utf-8?Q?2EYM5yRrAlz0AqG3LO4yG7LQQtJYOyfCwmzoEt5xr+b0C?=
X-MS-Exchange-AntiSpam-MessageData-1: vWWJFi8IGHjyQp28DQ4DNjP1h/+ZuOy396M=
X-Exchange-RoutingPolicyChecked: L4z9pO2F2HeWX0KirWKG0WpRUWaJESzWlCBdMVXm3WVGnqucFxaGQPkP6JKjySL+ZSQoo8FyapLD0FV3BdCU4yNZNo9IX0oCh5bx02B3Qi93gG2DdmD2UAOaHkW6FHZS5PXkl8v/mBhRexMglmsuQDMiFbQJ6P7quS14HRacAgTxzC6CxWer7SqNqXT3xi9r0Ukpn+UwN3hBXPqgXKmcr8jijOf7otlFAZSjHQEtFLV5r1pROYMq4Kz/POFj89aTZBGxai+6CpAd5DV2W1Nt4x+xLd9MfjG1JVCnemX8Cec7+/JQAHmPisPjoake0yQ9AtxpBti5KSGiiGurfaYGdQ==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9ca555e-00fd-47f2-834d-08df5b880ea9
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:20:03.0412 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eQzVtAtL4wkcitatt823mnf3KFVhcN1aDu9kZzNzilaQbKht5grdI4K63k12rQbILElvd7jJowz7MwyeHdFP3sBaPDJIboo33UE+IpXTAFg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR01MB12190
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: qcfeZPxNmURFM20Xje73-wob2WF8HCDwDT1vfnsmQ5c_1797434407
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SPL of imx6dl_mamoj has less than 200 bytes left below its size
limit, so even small changes to code it uses, such as the ChipIdea USB
gadget driver, push it over.

FSL_CAAM implies SPL_CRYPTO, which links the CAAM job ring driver into
the SPL. Nothing uses it there: the SPL device tree has no CAAM node,
and the job ring is only set up by arch_misc_init() and the dek_blob
command, both in U-Boot proper. Disabling it saves 4992 bytes of SPL
and leaves U-Boot proper unchanged.

Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
This frees room in the SPL for the ci_udc fix series [1], which pushed
imx6dl_mamoj over its SPL size limit in the u-boot-dfu CI.

Build-tested only, as I don't have this board: the SPL shrinks from
61161 to 56169 bytes, while U-Boot proper and the SPL device tree stay
byte-identical. With the ci_udc series on top, the SPL is 56433 bytes
in the CI container build.

[1] https://patch.msgid.link/20261211-bst-main-ci-udc-dequeue-flush-v2-0-c7=
5ce51f8abc@data-modul.com
---
 configs/imx6dl_mamoj_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/imx6dl_mamoj_defconfig b/configs/imx6dl_mamoj_defconfi=
g
index bebd9a6bac0..cd139cdbf78 100644
--- a/configs/imx6dl_mamoj_defconfig
+++ b/configs/imx6dl_mamoj_defconfig
@@ -17,6 +17,7 @@ CONFIG_DISTRO_DEFAULTS=3Dy
 CONFIG_BOOTDELAY=3D3
 CONFIG_SYS_PBSIZE=3D532
 CONFIG_SPL_SYS_MALLOC=3Dy
+# CONFIG_SPL_CRYPTO is not set
 CONFIG_SPL_OS_BOOT=3Dy
 CONFIG_SPL_PAYLOAD_ARGS_ADDR=3D0x13000000
 CONFIG_SPL_FALCON_BOOT_MMCSD=3Dy

---
base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261216-bst-main-mamoj-spl-crypto-35831525055a

Best regards,
-- =20
Boerge Struempfel <bstruempfel@data-modul.com>


