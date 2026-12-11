Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670DB606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 22:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H6VQYBdr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A3A340C68;
	Fri, 11 Dec 2026 22:46:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wK8j9k7NW9x7; Fri, 11 Dec 2026 22:46:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3E6FB40C30
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797029181;
	b=gmKqOiteyKW1iT6mGS4pXDP/TJYoftt8VHbiX+0gR84TravjxJZku1g78jPz69oQxX1x
	 cNUzx0g1rd4GnC6qE7OHdghGBe3CXetEZQrHHz6MwKMm3hbU148xiYNC18DbSe/XZZQVm
	 My4A2nTSrs2L3xwZPG2HlIPFZvQj9mrDqMLMKPRCCl93pvp2oz31TTCWlhV+PC2FVEN/t
	 u/RiP+5mOmjN1OOhYVV3vImXKdr41bERo8x4aMwOegI4hkV6561uG5bgdEgO8Da6Zj3QK
	 kNOY7z6VUO2MuCqbVB43F66V9eL5QgcHkw7UzADp026pGJPvihDE04KBLTwjqhpBbCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797029181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-MC-Rep:
	 Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:
	 Date:Subject:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=ggcAM0M9f56la/un34FO7ZDFXOACVWzrVysGzIMuI0M=;
	b=DUVvh74w87+go9fbjEGWch5hjIdbZnmlvrjWOfAcdRaJ17FqHW33uznHWyL946q8OYbB
	 Qn3Frov/IJA+R3d2QcBBTcB60RLTJjY/yrawCQbU3BYYOHNTnh7gMYwd7fa4O+wRN2cTt
	 pw2TdC+KuLJneEYuGv+HPYXEQf3pLxtM2xUHM3cEVtZXqe4bLT5+wRW0LqKA/PJVtP3tj
	 qOnhS17fANZJ9YwF2tO9CcoAW36zzP8SVmM4KEC4bFzN9XF2v4IP82owqOMnYD4zIKUmp
	 UgfZ11oPaqslIon6X775LBjc3U/jPapif3k8u/Syo5i4ObNrkx1/m7ljZlYIFjSTz2g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797029181;
	bh=ggcAM0M9f56la/un34FO7ZDFXOACVWzrVysGzIMuI0M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H6VQYBdrcX1HKwtVluLl212oddW1Qzhfs2RPIgmbgMSU+VFTzxyULC9XPr+khh8Cz
	 qKWqzaM+uIcWrxiVzqQIPW7bVdBkNkbVMEE7m9+gDoJgNPDu4QD5mIeQEn5fzgwuNw
	 rsoM/R1frnBZSf1jiryTbhVaHvEdOo4xFsNbpVmyfsSlOCe4W2A2cO9z9jHWDpnvgR
	 on6ZPtFZ9YJbjkwfa+EsmrFI1dCM2L4oF9d48tPzbGYLgVvAbsw7HLASMTDZqFe2SJ
	 uTipUUB1yQ82Dbep5WmDtbFDFWrQtQ/g5hEglkyy5oiah+lmSbOL/8u5z/BsbD1V7Q
	 1Yvdnf30tXDZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E6FB40C30;
	Fri, 11 Dec 2026 22:46:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 01510111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E6C95405EE
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l5C9Lv18kQF6 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 22:46:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9080640149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9080640149
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:16 +0000 (UTC)
X-MC-Rep: binary re single
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazon11023129.outbound.protection.outlook.com
 [40.107.159.129]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-83-cHBn_NUsOFSGpYL9sdEFSA-1; Fri, 11 Dec 2026 22:46:13 +0000
X-MC-Unique: cHBn_NUsOFSGpYL9sdEFSA-1
X-Mimecast-MFC-AGG-ID: cHBn_NUsOFSGpYL9sdEFSA_1797029172
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by DU7PPF0094BB5EB.eurprd01.prod.exchangelabs.com
 with HTTP via P2P; Fri, 11 Dec 2026 22:46:10 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Fri, 11 Dec 2026 22:46:10 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Fri, 11 Dec 2026 23:45:49 +0100
Subject: [PATCH v2 1/3] usb: ci_udc: ignore a completion on an empty queue
Message-Id: <20261211-bst-main-ci-udc-dequeue-flush-v2-1-c75ce51f8abc@data-modul.com>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
In-Reply-To: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <bstruempfel@data-modul.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: FR3P281CA0182.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a4::17) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|DU7PPF0094BB5EB:EE_
X-MS-PublicTrafficType: Email
client-request-id: 50ad6ec9-a5b5-45ec-97ad-2be64be17dcd
request-id: cc1f7272-ef88-49ed-0635-08df57d88d30
X-MS-Office365-Filtering-Correlation-Id: cc1f7272-ef88-49ed-0635-08df57d88d30
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|376014|366016|1800799024|10070799003|56012099006|55112099003|18002099003|22082099003|261102123227099003|261021121427099003|261022075727099003|261009223027099003|10067099003
X-Microsoft-Antispam-Message-Info: GRWzVuFA8CrlFY37keY0XrHpAOPr+hYNEw/y3CfmBH4c8FCxHUl/3vg+5mm8/Ud3KGp86nMM0YXK5pNJl6GEdMqt+vZjXK6p0GUMWuGnGsSijcd/kcKwKnu5UE9/Lg3JcSiUwNKPfty5hWwAQimg+XJBLv39OHXT8mgzIsgP/5mK7Hzb3KbrgasAdLswboSNdsvCcU9ujDz4H8GJDAA3pa8jTfAkEoFiqZWc98taM4IJW2vKYXBD9h6X/mcSYBjEoofFxkkgKKrqsHVBBAlFz7K9zkHoxPLEaO8nWGdH036qgULQs5BwPOEDAi8T+/48kzKitSTaDaj+98CT45CmnoZyw09pFvAMK6ab6ijpdTea1pkaQS8gcJADahvFWTeHjbo6NaUXYQNtiC2mfeHkOoMjJojfNo8j2n3QnZMCDvQiRGkQLtxqkDBm3PMohQ9KVScaatninL+nPt4cP03QzD7cKJRSiYkaTPuhSnWhDeWhCUwaqBvPnnEWur6yZSrWQ8H75zBrfI31dmgRz412XtFDGAfQL63q5eLUbJmLWHmXLV1wfd+TMj2aAtSvCbCUWv7iXj2KGNilXQ/Yu/zBmcyEMakqTNZfEGewP7eg2pLOdGJn8KAKrK+XXGjHddVblRfYjk/5Vut93OCCQbkh+D0lQoJeWeGIE92iI/fmEH0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(376014)(366016)(1800799024)(10070799003)(56012099006)(55112099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmdHNWZmU3I2c1RoaFhjN2VkS2U4M05KMU9zSThBSEJFY05MTllRVU4yQkVO?=
 =?utf-8?B?MXk1dUtldHlGazhvSW5qeFZ5SFRnU2pveTREenBUdy9vZzhYM2tIU1hLOFZF?=
 =?utf-8?B?NTZ4VUtGcjdMOTNzWnNCN25rUFpueDQ1S1RDaWQ3ZjVWME1PRjRIVGpMMDM0?=
 =?utf-8?B?cXZuU0pMZWxDdGtpUlE0QWowaDRUcWs2NndIZktMMlRUZ1E1TUgySzJvS1pX?=
 =?utf-8?B?UGl1RXNRRlZHWmh5L2w4TWd3alo5d1NQL3BJbzJQbldwdlpMZVFWVjYxTkVl?=
 =?utf-8?B?a05TVG5ZTW1yQXhualhaSUcxU2J5WHlRUmRLcThhMFowM1VVRmVvcmk2VFYr?=
 =?utf-8?B?d09SNGRKcUFPQ3ZRdGRDelFlNlVJOHE0eDNhUUtMTk93SlNxd0c3RmlYL0ph?=
 =?utf-8?B?Z28raFpjRC9wQ0R4UW02Qm5xeGVXSG9QSjJJT1FyZm01dTJnZFVqeUF3U0Q4?=
 =?utf-8?B?ODNod0V2ZmlOdDdreHlUWks5T0kyYnp1dFErMGtYSTREZGs4YnhBWXVrVlQ2?=
 =?utf-8?B?djNVN2NpWnZidkVzbnY5Q3N5cVM0NnFFR3hWVGtEVmR1cTFKQ3BBTUdTN1N0?=
 =?utf-8?B?aGJMRWxSVHdpYW8zZWFJcGFSTS9aQ09ZUk1xNUNUaVJxK3k3TjFCWjd4cWtH?=
 =?utf-8?B?WWpFakxhcXpoZ28wUG52aHZhbU5ybGFFeWZoOVlTWCtjT3k1Z2JRc1hyMHI4?=
 =?utf-8?B?MnJhbFpKWkJxZmdBUTlPU1RXUG5sTHpINFp1dHc1ei9hSCtodUY0OW5oVzRK?=
 =?utf-8?B?QW8rVDMrSlFMRWJBZXdFZ1Bsdmh5OTdHYkFRVWo5SHQ3K2VHN0VMRXh3YW1p?=
 =?utf-8?B?UXZMbERrSGFZMDBrT25zNVBVZkFmTTdPckFOcXE1OUJ6bVVub1hycHJrNEFv?=
 =?utf-8?B?MEh0TkVZNDBLMGdKMnJpSmhhc3B0V1hHNGt2UXRmc2VTNmE3U2k1OW1UWkJz?=
 =?utf-8?B?SEtxMmVoenZUeHBiZlRCUHU2NVhiNitjUkE2VDhyQzhxSWJZM0pVdnJjZ3R4?=
 =?utf-8?B?Ky80bUVTL2l6TXlVMlJjMms0Q1dBN3hoMFB0WktreDV0VUF0RHAzSzBoVk0r?=
 =?utf-8?B?NVNWbVhaaWVJMkhvdFBOaWhZVXpTTDJGeUd6WHd2NXhqWEs2dHdyb1ExUTdG?=
 =?utf-8?B?aDVCdjh4a2NPNjRhOEVTYkhzMm9LUldKeno5cUlQcnUrQk1MYjI5eklnYW5U?=
 =?utf-8?B?aTRuTW9ENEVOOEJWZjE5VXBMdGEvSjR6N3NtK0tYUXZDU3hDSjcyemJJSmx2?=
 =?utf-8?B?THpybUxVUjNtdyszMlM2SEQ2cE9pY3ZxTjBKWEFjMExFTlpGZUtKYlY1OTgz?=
 =?utf-8?B?UnlBaXZab0NLOXZWZlpQOHVRNndzR0FjbmdnVWZ4TkdEZmhhVmROUmVrSDBJ?=
 =?utf-8?B?eXhIb3hodFl5NTM1UDhkcE5ySU9PNDFOTkVQYmltMTY5VjN0V2lMdmlrd05k?=
 =?utf-8?B?Sy9EV3hJbHZaR0dKN1JNMGJoSTVXZC9xWXpOTHJBbnNsSGlhQlZCYUVFYUZ6?=
 =?utf-8?B?YUJVTHlINkZmV0I0Y0lNMng2NlJobWNtRkJpZHlYYlRUYU1KTWVZOER3dUQv?=
 =?utf-8?B?VkJkcmJzVmpZQkNEbitROWtMbWZhMnNsa0FLYXlSV3MveTBMZjZseVBmay9S?=
 =?utf-8?B?NzM5K3VGMTU0dlZCMmJPOFN0MjhkNkZQaXFOYjdTYlM3Qmt3aUhiTDducVdr?=
 =?utf-8?B?Wk1oNmo0cVJsb0JFTlZiNHZBZlJoZkp0MUhCZEttdzZmRGxoQW13QTU3T1Fq?=
 =?utf-8?B?VWhrY2N5YWh5NXBub3pFRTIwL1hpUitGaWJGS2UxbS9qcDZSOFZUZE9JVjFv?=
 =?utf-8?B?VFZ0bFdTRG5iQkhZaVZTY2FhdHpIZm5wdko0OUNFUFd6QXlnaXNlZVMwbXpZ?=
 =?utf-8?B?Wm5ieHB4WHdBUVlMaTMxbVZLOHcwd0FBM2Y3WUs0WXRiaXNZNDFNLzcwWGNv?=
 =?utf-8?B?L3JVUkgzb1RvbHBZb3pJeHZrN242Y2hHRWR0K09BakVrS1h6d01lNVFiTENK?=
 =?utf-8?B?TnZVeldUV1BzUkRpT3M0T2ZOMDVRYmFWa1FKNG1jbzJaTklqYmwwZU51bHli?=
 =?utf-8?B?eUdvK2tWV2N1UHh6VlVqWU1NSkR2bDM4dlFOenoybXE2dmVmUjB2a01iU3Rq?=
 =?utf-8?B?eVdPeTV0YXYwS3ZwZ1lJMys0VXFGMDA3VVZ4VDR3V2NmR1RxamtsWTI0a3F0?=
 =?utf-8?B?UzlZSVhacGN4VHd4NmlTbTNuK1huNitlZ0MwVjVQTUUxWWJiOE1LNmhmODJw?=
 =?utf-8?B?aE5BWFp2bWNPeGNxc000dlptU1BRYkJ2TDkvK1FuYURkczJWeS9KUkt4UWxB?=
 =?utf-8?B?WTIwZG8zRTVxN0FOUzZaWkVTTENtS0FiclZrd0dFamt1S0lmWnEwOFZPc2Zw?=
 =?utf-8?Q?85G9X3O8LxcSCx+EDqGqZC4tlJuAWxUgqoVWxxlLC6ydS?=
X-MS-Exchange-AntiSpam-MessageData-1: jceels2uksceet0tCiahG0LhNMHNVGrKhHc=
X-Exchange-RoutingPolicyChecked: QRuHG4IpUdBtvhQFpWEkWeisoi8gpUhf9MIpVVvAI0ekj5FDQMWhaQk1aDNyGmk5vHBypLwnEiim+4NtyRzYSRmdpRzt3FeJ+EECSdcYolc4y3YSRX6de3cZdOQ05bcvLWOxnkP77Sn1IeoNNpHcmFivLtK68/Do9Lio0atVjimUcrX0jYipUKxDCsUaFqZhiNVW/WiZdoUhDGBpXUOpElx3Z4lHK3yF5tCaepdl82rwqQ9DlC2/Bu7iWLPDpg4guvUoCE/BP2ovP9oQua6Cb+e+47SVVvrcPvAGOTVnXNU2Y3jpoAUXsTKJUqLujFvqwrO3osfP26yb92YYiVP5nA==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc1f7272-ef88-49ed-0635-08df57d88d30
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:46:10.3712 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m6V0ciZpFl1hJLyc+FWSYGUTZkZh8nHevzkeNCLhF9DfGq+jgd71+ctvDfQO2/3Ymu6puLwGqFjZBtOkI8wUyE45bhyvrE/Ru8EYKhbIBMI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU7PPF0094BB5EB
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: A_4mqOff-t6RWK94cou75dNuvXVjbiiR5MLVfNF1iZc_1797029172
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

handle_ep_complete() takes the first request of the endpoint's queue
without checking that there is one. If a gadget driver dequeues the
request the controller works on, the completion interrupt can still
arrive afterwards. The list head is then taken for a request, and its
garbage complete pointer is called.

This happens with the mass storage gadget (ums) when the host sends a
Bulk-Only Mass Storage Reset: f_mass_storage dequeues its pending bulk
requests, and U-Boot stops with a synchronous abort in
handle_ep_complete(). Return early when the queue is empty.

Fixes: 70eaeb03c1fc ("usb: gadget: ci_udc: implement usb_ep_ops dequeue cal=
lback")
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 drivers/usb/gadget/ci_udc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
index 53796887dac..276e742f486 100644
--- a/drivers/usb/gadget/ci_udc.c
+++ b/drivers/usb/gadget/ci_udc.c
@@ -731,6 +731,12 @@ static void handle_ep_complete(struct ci_ep *ci_ep)
 =09in =3D (ci_ep->desc->bEndpointAddress & USB_DIR_IN) !=3D 0;
 =09item =3D ci_get_qtd(num, in);
 =09ci_invalidate_qtd(num);
+
+=09if (list_empty(&ci_ep->queue)) {
+=09=09DBG("ept%d %s: completion without a request\n",
+=09=09    num, in ? "in" : "out");
+=09=09return;
+=09}
 =09ci_req =3D list_first_entry(&ci_ep->queue, struct ci_req, queue);
=20
 =09/* Check all dtd are completed, otherwise return for next irq process *=
/

--=20
2.56.1


