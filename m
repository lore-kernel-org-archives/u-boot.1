Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EACF606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NY/s7QKG;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=QThCO0nU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2985641099;
	Thu, 17 Dec 2026 13:32:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BR6xO9LnI8nX; Thu, 17 Dec 2026 13:32:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 542E2410A2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514360;
	b=WJ5YN7Bq2uYqoksB3xWewIJUgFl+RO3ZZSaum0xD8j294m4zrt0NM/UPrFO0UnANfBL8
	 psDPIVGTIDoV9HPNKoFzp+LuGfXOQoJXuaAC2H5QBPYI7zTXF+zb6UttSFJ7w06fSeOaP
	 4L0i9EvbCBaWTV+6FSYwm7spw/ZsOcqQt5Px2z9EVADdxzwnezqcwVDrLf1k7KuXqH2xa
	 fMJKCU6P1c/RnOta3Pu/3wj5+o74DT6G/crEiKxD284p4iNM8jQhfVQmtCUa/bj2ovw3W
	 6tdSyNYLWIxYuIgB1oaVZrtPfXMfiMu5tdVu1CW6RjSy1zQi8phmJACp8cLB25lA+Iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514360;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Type:X-Change-ID:X-Mailer:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=f0eyFuEdo21xI+5XVzJE1KFLYOVRbzqRgqb3ggBGUbc=;
	b=EnrlWX/ee3q2GUOm2PRxbO4IdMPOugs9v4H+jb9gbulrAAXt0DtPgsLjtyhPLRTNkpSJ
	 hWl7VEJT8qcW8UGH9JQgNw9k5yOepX90l4UqbpB8r9B/gmuZJN9C0O4d9E78AgCRkjqWo
	 r0ja5Zgaxh8Y+/BlhxmsUZv13yY7gFbIZkSJOWhNhLUt4z3oY1v+S2ljAueBkAK8X15Cx
	 7MO0/0VCNaVKB3M9WdHUK6d106UhB6La9+RJjP7aeJ3Ph0Haqd9A0t5dWEhGpugqnrCU4
	 1zrnQofXSmeYJagpDba+e6tjcQld1IgH0c5I7us3Z6iaziEiYZy3NOmAcBuipv2GREw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514360;
	bh=f0eyFuEdo21xI+5XVzJE1KFLYOVRbzqRgqb3ggBGUbc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NY/s7QKGuC/wXPLhCJYISAcXq2xwHhTAH0yKTGplnGTfgzv4mHOq/VOipw+NCR+FV
	 tczHlBU2xlZCKIGBYBTlpsWsEefROZqaJn3D0dTLOq315wofHmPrbwr8ZsTuNNSUxW
	 I2ViCqfI9H4AU8FEOjldqOZAGa2PbcLhcjcK7RvE0TGG7X0XA1dg2QqhtyHQl1h1cZ
	 N76b+jLGV2ttTHk34lwAiVX4ChNEVkyoI8VA3KAsO9vRkQd1AfMZlT8wLldPXAdfv3
	 GpfRjMyjrTidOY8jGM2190pLtyJZuQrf9I80Q5qd4HDrEUc5Znw1LlwXVJ04X7sU0e
	 rP39GgZrieaaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 542E2410A2;
	Thu, 17 Dec 2026 13:32:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D090725C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C189E81F1D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BnrWhq_cFj86 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:50:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B717F81E82
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d001::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d001::1;
 helo=sj2pr03cu001.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=QThCO0nU
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazolkn190120001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d001::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B717F81E82
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f0eyFuEdo21xI+5XVzJE1KFLYOVRbzqRgqb3ggBGUbc=;
 b=QThCO0nUXDD8QFKwWGwPTBLBPi3T/l79PFLyDyDS2081JfgTaD6KjIpEqyP21SvbBBZpWhpOiRYeSz33JXdENMscjeJqW+Al/mywoFuiV9yOx7WG7Jk69Ceoo7B0G6DG0ugHP32lVTTkqtvDFeiwjOFpz9NNzPdymXpc/qtAEThmup9UTl9K/O+uV6je+izqumFldZiAsdxomscnZEuU7f+zy49SMtx9Nb0vy7E6TvfA7zoIs+hlZVClTePxU6jx9HVAvXECqTRUGUHK3FGKq6rq3LbYyKQn9I6ZdVMc+HA2VdP+4od8LNCrWBr+bIy7UlwmKluuQ5smkY2z9Vzmbw==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by BL4PR07MB10449.namprd07.prod.outlook.com (2603:10b6:208:4e4::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:50:41 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 03:50:41 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Andres Cera <Andres.cera@hotmail.com>
Subject: [PATCH 0/3] usb: tcpm: Fix PD message loss and state machine re-entry
Date: Wed, 16 Dec 2026 22:50:34 -0500
Message-ID: <BL0PR07MB4132C1A0A1BF2CB89289D386FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261216-fix-tcpm-pd-loss-main-66b1e8c5171f
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: QR2P297CA0003.MEXP297.PROD.OUTLOOK.COM
 (2603:10b6:3d0:6a::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217035037.2148466-1-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|BL4PR07MB10449:EE_
X-MS-Office365-Filtering-Correlation-Id: b86d485b-ab84-4c53-b95b-08df5bf0eb59
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|24021099003|8060799015|25010399006|4140399003|260925184616899003|22141099003|19110799012|39105399006|5072599009|23021999003|15080799012|25031999004|6090799003|5062599005|12091999003|40105399003|56899033|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?cGZFeDRNL0Uvd05LT0lObldzb2prVkhBbnRqVzBCVkcvYmMyN1FBeVQ2dFhh?=
 =?utf-8?B?NDBVaGNGeWd1N3ptTllJUHlZTUQ5dHcyVTRXSHZWWUhTMnZtbEJtM3paVEU4?=
 =?utf-8?B?aDRNK1RUSmIydjdxN1Avd2dwR0ExZkthbEFpc0o3STFKQXhrelpKT3VRNXd3?=
 =?utf-8?B?VFRwSU5jK3AzTXVJTGdscUtnSmdVZTkxa0ZRWUhOUjhlTFVsWlVpeXc5akV6?=
 =?utf-8?B?WTExd1RQeXp0VUFraVRISGEwWHhUQkZHWm9qdThMUmlNS3NRc2ZzeW84eDND?=
 =?utf-8?B?TXhLK051N0lOMi9KR1RoUkZVYncvUWZKOWtaU0phQUZ0WlNlVFhyODJFYTlX?=
 =?utf-8?B?M0RFajJhRTNKUzFnejdCTm0xZHgxeEM1Z3pVcml1VjY0ZUtTaGNsazNnd2VI?=
 =?utf-8?B?SU9EMEFxd0FKT0Q2TEluNVAvaUh1dGdtRENjZFdPQnRuNUhVeWhiZUsyb3Zw?=
 =?utf-8?B?ZTdpWFlCb1FSaFdPN0ZTMEZ5alVucUlacEJsaSs4bXF6VjdiVUxVZWNYZUxo?=
 =?utf-8?B?VFZzWTAyczlySmRwbmN0b0RMamt6MExUQTROZTZaV2F0Q1ZqZjh4WUVTMmxh?=
 =?utf-8?B?Qm1wTG5ySG91dmxjcHNWeGlhcmdNbDBtbkpET0RBM0owUFlaWkFzcWtSc1Bz?=
 =?utf-8?B?dXZ1Y3l3cmdBeXB1d2YzWUY3Nmh6amM4SUpTMUgyWitVdzRSSGJuYmV3ODVK?=
 =?utf-8?B?L092ZWtnU2RNQUxnVnVmdDNkUXZSTm5wRkFDVEU4UW1Rc2NSbXhUVzBjMG1D?=
 =?utf-8?B?TDhwc1pqMFVjQlBtSTY1SytGaUcrcnQ1YlpNYXdXZGNUaHk5RDcyeW5SWVhn?=
 =?utf-8?B?V0g2ZjNFWmtUbWhLUHZCaUloVG1PZDJGTWVnWk9TMzJmaTdUQlRrSzJrMXA3?=
 =?utf-8?B?cVhtYUxyVWloY3NQamRRSGVvM25rTWg1Q1Z1LzV5Ri9FL0pibHV4MUV5YmZn?=
 =?utf-8?B?ZnFOTmxoaGlTWkVxdTBEcllpeFo4S2VjQ2lvQW8raC83NEtkOW1FL3NRUE1w?=
 =?utf-8?B?N0lSVmhKcUpmbWJ1QzJqN0VVVVpuKzJnS0kxQmhXejM1VHFQZFo2a09vbkFN?=
 =?utf-8?B?OXBPaXo5TXJGVTNKR2JIQWx0REd5aUU0NkhmM0kwUFN4bW5KekgrMllHR0U1?=
 =?utf-8?B?TU9YY1ErVks5ZnlnS3VUanhMdlpmUWlUSm1RS3pOTTJWZGNvbEtYVUxnL2Vm?=
 =?utf-8?B?aGxBOVllR3NXUEFyakpic2t2MElIdUJGdUJvMjFkZDhmbTZUbXFtZjVESFcv?=
 =?utf-8?B?TGxTWFNPVC9MNUcvMmJsbURFNFpnSjg4cEo4OHVwYjB2dXlDYkNFalNXa2lD?=
 =?utf-8?B?WjNjZ29NL3JPR3hEWS8zMHNHdlRWODJxY3NLYVVZTVBLUjZpSU9oQWV2VlBS?=
 =?utf-8?B?NDRKdTVucjNGTDdQeitWdllJTytxMVR4SDROVStVbUN0L05RWVhhb01IekF0?=
 =?utf-8?B?NWt3ZmtmazRyMUo0ek9PUjJkdmgxYXJHeEhIVEVVcDdrQTRvVWVGTEFHelhH?=
 =?utf-8?Q?HbvP6qx6i8ySR7lY3WAtWcIfEFs?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QTNFRWpQY283YTBpc016aU9wMzBZSTVFZ0w0azJwRUZObGgrb0dCQk5qQ0dE?=
 =?utf-8?B?bTZTaWtTbjdZNE1LaHRUOEFmbWVBZ0pzOU0yYzlrTnd5RzBHWng4WVlpZTI3?=
 =?utf-8?B?MzlVNnlOa1lNaFVodlZid0h6ckpXYmVtRzNzWEpnVG4wajdxY3NiQXBVc0NP?=
 =?utf-8?B?WjFEV2U5K0FMajQ3WDBwd2p3aU13VmxWNFlyOC9xQ1VBQno2aWl0b0VLUXJZ?=
 =?utf-8?B?TWFvK0x5dHVMU2VHaEd5RUhid2Z6QkpXc1BMM1NxNUZlZTZYS1luaWFLc0xq?=
 =?utf-8?B?VzdhMk1TMWVNUUpwOW00dUVNRFR4VmNvTFBHMEdxVGZTYkZ6TGFybVMvajk3?=
 =?utf-8?B?Y2NmSmpHenkxZUI1NDlpS29KOURBTE9ud2Fhd3dkaytTVys4NkdMbi9XSjNF?=
 =?utf-8?B?WXFHZ3Y2cFlxeE5WTFI3ZzNCbk14ZTlXdEpqaU1sTmZpLzE5UEZyOU15azdj?=
 =?utf-8?B?S0ovWW1zY3ZtRG1FNndlekxRQmVoQ0lMYTUrc3VzUjRQZXFSeHoveUJGMmFU?=
 =?utf-8?B?bHovbTFWUmE0M1ptdFRtRERUWm1VbWVhQ3ZHNzRjYUlqRVpKbjV2TmFLa1Jr?=
 =?utf-8?B?Q2lBbXp5cU1PeklLV1BUYzJLckV1MWlOQzEwYjZ2akwrRE9seHBYaEFpR1V2?=
 =?utf-8?B?b2tpOS9TV1lGWWpNbnJPZGNkZDhXcjJaYjBxQ1ZRcCtYaC9LOUlxeXRzajF2?=
 =?utf-8?B?alY5ZTEvSjV3c0ErcWl4ckFSQzhXWE0vWnhUVDVsaFRSUGhRTmk0YTBiekJ4?=
 =?utf-8?B?Sy8wV0QvSDZkc0R5bGFPZmZyYTBtUUZTeGhOUVRzRXcrZzc1eTYvQkpPVjZX?=
 =?utf-8?B?ZDVsQVhsNGkyZE4zNndRcllPdXdrQVBNMGtNdWpMS2sxUjFUc2ZHZUM5MGxE?=
 =?utf-8?B?eW93T1ZQekN3YWw3NGYzc0x5Ri9iSHhJUC90c2NYYUVmTTNzTjkwYzNWWmti?=
 =?utf-8?B?anpSZmZIRHorUmdqcjJETlB6OHIzai9IZ09tblB0WndtajNPMzhRU0pUclhK?=
 =?utf-8?B?c0JwK2cwcEJyWGtvRnhNTHpXZ0Q4M0JKaHRqV1dUcTRkNVNRZDFsQmJ3aXp3?=
 =?utf-8?B?M1p4OGMwQndla0ROd281SlBhUlB6K0o1OWxBYjZtTFUrZTYyMVVRNWZ0REli?=
 =?utf-8?B?Vy9HQ1BIT2treWdDL2NsenY1VnZLdGVZdlZ6U1ZvZHMyWVhFSHVpOTUvUzMv?=
 =?utf-8?B?S280Y2VNTHViT0ZwbDk3ZmF0ajkvWTFXcXlVdW5wcDg3UGxLRGtaaEh3Z20r?=
 =?utf-8?B?WjVlOVNSbSt2bnM1anRkYjhLQmowOUlVYjdwSmNWU2dKNDgyOVFSNjVBQ1cz?=
 =?utf-8?B?ckorWkRMWTArTUFpWkwzTmZIOUZETzg5cXJ4UklBNVpJOG9UZnZIVDlGekdk?=
 =?utf-8?B?c3Z3aVlDNnlNazJMMjBJdjJVcFY4VjZteFJiVXc1bXFScFBYdXIzOHl4UEl2?=
 =?utf-8?B?NWpmYUV0azV5NDhuaExDazlzVVBMa01kTmFjallRSXVZdC9wUHpKNWxRNEpK?=
 =?utf-8?B?VzNET3lnM2h1UFJ4QlZLeFhscGtacVlSVkdMcE9ONkt1a0pUT0VublB0SEVM?=
 =?utf-8?B?WFpYTDhpaWR2SWp4QW9DUFhMaWV1aVRCcTZXNjlaSHkyQ1dZRHpjUEVwZzFD?=
 =?utf-8?B?cWZXM0dCRGpuYWhCYkxoOHZrNFRTUEU0WmZvRDFzS3d4aEovbFdmOUt2eHVB?=
 =?utf-8?B?L2hkQWtpczE5WDFjQTNQVEdQTTF1Q0FQN04xSDh5MmhnTGc0bVoyN0JjU0pm?=
 =?utf-8?B?VnNZTDJzVDdVcGlIZVp4bjNwckhQMGpHL2IxZitiRnd3aDZxV3VFQTc4a0pD?=
 =?utf-8?B?V1A0bDM2TE9CY045RWhLZXF4L0hwcU5KQjRGcUcwaGU3OW5tRy9ySkZVU1d3?=
 =?utf-8?Q?M4fXK2oVfKnnB?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: b86d485b-ab84-4c53-b95b-08df5bf0eb59
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:50:41.3292 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR07MB10449
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a ROCK 5B+ powered from a USB-C charger on its front port, two of
eight boots on an Armbian build of v2026.04 restarted before reaching
Linux. The cause was never found. Reviewing the TCPM and FUSB302 code
on that path found the problems these patches fix. The series is
offered for those code problems. It is not claimed as a proven fix for
the restart.

Patches 1 and 2 cover a warm start, where the board resets while the
charger keeps VBUS on. With VBUS already present and no offer within
310 ms, the sink sends Soft_Reset. The source accepts and sends
Source_Capabilities again, and TCPM enters SNK_WAIT_CAPABILITIES once
more, which enables reception.

Patch 1 stops that repeated enable from flushing the receive FIFO. The
flush could drop an offer the controller had already acknowledged with
GoodCRC, so the source would wait for a Request that never comes and
then send a Hard Reset. On front power alone, a Hard Reset removes
VBUS.

Patch 2 reads received frames by the FIFO state instead of the latched
interrupt bits. GoodCRC, Accept and Source_Capabilities can share one
latched bit, which leaves the offer unread. The driver now checks
RX_EMPTY on every poll while reception is on, reads one frame per poll,
waits while a frame is still arriving, and does not read after a
received Hard Reset. Patch 2 depends on patch 1: it uses the field
patch 1 adds, and without patch 1 the flush still drops the offer.

Patch 3 stops TCPM from running its state machine from within itself.
A reply queued while a message was being sent started a second
transmission that shared the first one's completion flag and entered
the current state again.

Testing on a host: tcpm.c and fusb302.c, compiled unmodified against a
simulated FUSB302 and PD source with simulated time, in four warm start
cases. The I2C bus speed is 100 kHz, taken from the device tree and not
measured. Without the series the offer is flushed and the source sends
a Hard Reset in all four. Patch 1 alone fixes the two cases where the
offer arrives during the flush and not the two where it arrives
stacked behind the Accept. Patch 2 does not build without patch 1,
and with only the field patch 1 adds it fails all four. Patches 1
and 2 together pass all four. Patch 3 changes no warm start result; in a
separate case it makes TCPM send the Request once instead of twice
when a reply is queued during it.

Testing on the board, all with a test-only serial trace of PD events:

- A v2026.04 loader without the series made 30 cold starts on the
  front port with no restart.

- A v2026.04 loader with these three patches and Peng Fan's fix
  78d5f8cb ("usb: tcpm: fix inverted poll condition in
  tcpm_pd_transmit()") made 45 warm reboots, started with the reset
  command at the U-Boot prompt, on front power with the charger left
  on. There were no restarts, and every boot reached a 9 V contract.
  30 used one plug orientation and 15 the other.

The same warm reboot test has not been run with a loader that lacks
the series, so I cannot say from the board whether the unfixed code
restarts here. If it does, I will post the result as a follow-up on
this thread. Until then the series is offered for the code problems
it fixes, and the board results show only that the series does not
break warm reboots on this board.

Signed-off-by: Andres Cera <Andres.cera@hotmail.com>
---
Andres Cera (3):
      usb: tcpm: fusb302: Preserve queued data on RX re-enable
      usb: tcpm: fusb302: Service RX by FIFO status
      usb: tcpm: Do not run the state machine from within itself

 drivers/usb/tcpm/fusb302.c | 46 +++++++++++++++++++++++++++++-----------------
 drivers/usb/tcpm/tcpm.c    |  7 +++----
 2 files changed, 32 insertions(+), 21 deletions(-)
---
base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261216-fix-tcpm-pd-loss-main-66b1e8c5171f

Best regards,
-- 
Andres Cera <Andres.cera@hotmail.com>

