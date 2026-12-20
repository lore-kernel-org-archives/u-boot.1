Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A670606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 20:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g11xKMNX;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=WfI47Yf/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6DFC160604;
	Sun, 20 Dec 2026 20:18:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ipjQXUnc3EQ; Sun, 20 Dec 2026 20:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BC83260607
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797797879;
	b=sVNA+fiyS3POl8zPZuRPE6vSGEINP/bVx7cAFL5B9pOJBl/o95iVM6af9NajsF4BDhJj
	 MqxNbxUct4idoPGm9fqWsTaK0OXY5KhT8ccKb23+PYn2RHQaz4mwitHR5aiW0nbJ0F+xK
	 XK7gbhgJCKiIgNglOZS6fjxf+PYMu/0KWaOa75b9mJJNBPv2J11Y/DB3Y4OQ1hIt6ii70
	 Cd6SbRChP7Tq7vKEOGpFxbeSJQe4Wn/gogce0HkWiC9N3fJhHIsY35LOrystZfeqc+5mO
	 +3mi9x9QsW8qffcEO+6jN6wBNNF6kHkL0TeK3S16+Xp7hvIP+MQ3RkMgn/he6wrDDvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797797879;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=R5aAbObHUOKNZFoWsm4MHxB/+H5i/otOf4UEefCSVD0=;
	b=Bkao1I4/ZvGcqRUX8G3SxH7fxlcBNwrkN0DcIrmYvCEnIakXoof1lnzHx2X9nNrwktqi
	 yJFI6HJ6TfTO5IfIOQEvtTT314AG5P6O5fQfei5oIpzJdUJqvagnc+fePUmf8oJhsBqyb
	 4uk/6wNRofeBsveHBpd7mrm/O9u4vt5HGJ7VFrzL09JRWfrWzYjyuUZHkK8dFPiclkLXg
	 4RfR9bidJzukHYBUQEL5hLcrJApp6UOvXHov/y1dSfraV5359B5zjT276nL7RDLh5YsPK
	 UjDfK6bxCbFy6QiZYnM25dTmlHMpucJToXQOqzxCczU/gx9gwMiHQ8aRlVZf3QafAOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797797879;
	bh=R5aAbObHUOKNZFoWsm4MHxB/+H5i/otOf4UEefCSVD0=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=g11xKMNXcG9x4aDkR/KI4VyVtp572dVFYUEszIWJZxB94yEhD26rUf+3iKnHe+EN9
	 3dVAvLeF1lWRF2D8GpIsFrqUL6mHHG1fFWSIRDoEeo4RSbd+zgX3H5khwl6OmBTpx2
	 dMrC2ZI0izDbleTVjsKJofkMp4xg61ctm5H7y7Azo5GHNICy197sYjGf1thGQMPgWI
	 pcc8ne5exZQntUziyMuwOLwaGqMygFAmltXkYMUOsCI80TT4hiCedeYB3man6GWXxA
	 kb4Pbx9aqp9mxqfYjqxLKdodF7zjkfCNBj2w5eY9YSBxpI1vVGfcAH20bEiLNL9O+G
	 wvjOT369vZGyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC83260607;
	Sun, 20 Dec 2026 20:17:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 644D336A
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:08:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 49D0680F29
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:08:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id znSdL0zZtKPO for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 18:08:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5E7E380F28
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d201::3;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=murattimar@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=WfI47Yf/
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazolkn190130003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5E7E380F28
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R5aAbObHUOKNZFoWsm4MHxB/+H5i/otOf4UEefCSVD0=;
 b=WfI47Yf/qJPSqAXBmRMENcs+IeqwaCuqFFQK+XRUb1B98swXqnRSITZJVse4iyqGXMokuybeLqFvV72Wu/DK0k4s5sks8Gh9D173eT0N3B8ORGoTDCk5TueAtERyX308tfaadpgu9jWh5ZS+/NWDB/AQJrW5b8xx+SWwcxFdRuQWZ2VenoD2e72OZPEWbGTAg8ByjWwyYQw6QMU8c6lEyNiv7E5iZfAOhwKmLKDEILy9PIP7q830AU/MQeHFGH/oSEmu7h4Vz61rK2QUphLG68Xorm64okbYUCyk1TwWXkyEdozczUEVqmFDm8S8RkJhd3PZhDi7nHjSn4U/6/NjQA==
Received: from AM0PR09MB2721.eurprd09.prod.outlook.com (2603:10a6:208:124::20)
 by DU0PR09MB8219.eurprd09.prod.outlook.com with HTTP via P2P;
 Sun, 20 Dec 2026 18:08:43 +0000
Received: from AM0PR09MB2721.eurprd09.prod.outlook.com
 ([fe80::1f5a:4a89:b74f:5606]) by AM0PR09MB2721.eurprd09.prod.outlook.com
 ([fe80::1f5a:4a89:b74f:5606%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 18:08:43 +0000
From: murat timar <murattimar@hotmail.com>
To: "Gireesh.Hiremath@in.bosch.com" <Gireesh.Hiremath@in.bosch.com>
CC: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Subject: am335x: guardian: Question about backlight brightness handling
Thread-Topic: am335x: guardian: Question about backlight brightness handling
Thread-Index: AQHdkK0A3GWNit1ef0edIYxRCTyLbg==
Date: Sun, 20 Dec 2026 18:08:43 +0000
Message-ID: <AM0PR09MB2721EE485450B020EF146C85D35A2@AM0PR09MB2721.eurprd09.prod.outlook.com>
Accept-Language: en-US, tr-TR
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: AM0PR09MB2721:EE_|DU0PR09MB8219:EE_
x-ms-publictraffictype: Email
client-request-id: 04803415-f542-4c27-88cd-f4f3a6034c43
request-id: 36302f7b-daf9-4245-9aaa-08df5ec4486a
x-ms-office365-filtering-correlation-id: 36302f7b-daf9-4245-9aaa-08df5ec4486a
x-microsoft-antispam: BCL:0;
 ARA:14566002|25010399006|19110799012|8060799015|8062599012|31061999003|4140399003|15080799012|15030799006|24021099003|55001999006|40105399003|52005399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info: =?iso-8859-1?Q?lRMhSBCKCuqFeZ3cWo05k3I7cliCjUo8l0eAQW1+UtUCm5COCOpMcKMVej?=
 =?iso-8859-1?Q?AfjGPCZU7d6HzZBjnXxsMT5xwwMeeSDo74sIt9QxzC7PJjFBQnXAbB/550?=
 =?iso-8859-1?Q?kMxbJGIw4X3iAD8BbDNwxjNmBFTLUfzYKDFdCupqm9xHKt0UfUy0Lv6f6G?=
 =?iso-8859-1?Q?1PnxHqLIdtET/McV6iSp6GvK8LoCEh0bs6lALGRSdCaEZh0ZZ0DV4R9Rzs?=
 =?iso-8859-1?Q?4mmEeMAeFvb4n6eZcHpMVuhqCLFG/UI7OFVjAVTHq5lYBk7/UP84xipI/D?=
 =?iso-8859-1?Q?rPzxHs+buBsgUGJkpkSLLjNd9E6f3Ku497blovJWatGgR6hhF6njnBgc/i?=
 =?iso-8859-1?Q?sN3vBS9SW97oB3N9NeDxd4TrwagYdpkUCAtxWTogYGA75vfIzEbGBojKc8?=
 =?iso-8859-1?Q?pq2B6H3WPOiXA93eypE44ZcLTmeL+l5fdb7LDhp43BOYzLzJqk0xDPTMZ2?=
 =?iso-8859-1?Q?x88UbySUjo/ckHBLF56vDQMsHR+7rE0r7anL+gCEU54wbmAQOzqZptnYVo?=
 =?iso-8859-1?Q?QGCt0jxLnazQbG1bJktK8qoUirdNt/3RIbbMLh7w1dxFP8W4e8LEETK0Wo?=
 =?iso-8859-1?Q?+iTZpInIQXyQmybLoZ7mAFeZ0vgPfkMU/vxaDbcaXmyP6auM0AvoMcMjqf?=
 =?iso-8859-1?Q?I8XWeF+bBasi1BO1xVYHXpZcSgcz8mEBo21DAkfV036z/3lVNjTArLB+OL?=
 =?iso-8859-1?Q?rYu2Nze7gtQ4higdm9zF1IeP4GF9IUgqHtZ7l1W50yKhwK5wWLwCRZqbYE?=
 =?iso-8859-1?Q?a4nR0Kvlbr0yHa1nPWevHaTtoDkGnejGIsmm40FwpzlmvuL7G+p5eB992U?=
 =?iso-8859-1?Q?tXbtJjUnTb/by0IZHCQm5vbPNLu0Pn+cGBsDO7ZGf8cx09R5zV5GHEOnfE?=
 =?iso-8859-1?Q?Sowipt89o/EMtspm8x+dfCCsG7JiCdAWyoVYFPSvzyX8ij9tvB8397xH0O?=
 =?iso-8859-1?Q?c24kkE+F1VeJvNx/2Q3Kieuwxr62QeevrORLZaxC8PrQCosqCQIDdcpET0?=
 =?iso-8859-1?Q?gYIvkw55v7hEjs116rt1dEAzzXD05fqnpxtX0F?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?ioaY6HT/T5A4sBMeQJlW4SAo5dW6pitSpeN76B5sPZo0eDHmJazZSEzfEG?=
 =?iso-8859-1?Q?79at313Hm5WvSZybGYfwFPOEvrv1SWs0gPNcnGg61Cqm26zQMMl4YU+Gtu?=
 =?iso-8859-1?Q?VlGV5AwR6iGICOMPY6Kaw1d4mS9mENbOP8tGbFe3ZatN6D3nJqsY0J95Fm?=
 =?iso-8859-1?Q?ObLhQ8OsJrXIlloce6+WxftfMKIPIsBYa5txS1tazgglLdD6v5PhS1J3Tz?=
 =?iso-8859-1?Q?nz2wOCb909QYnRMKAYaW0oodyBbIYM6EBA9myEw0Gi9E3IpD4aeuHek9Rd?=
 =?iso-8859-1?Q?wBBkjqWRScnn15nyMPEtUXZOQBPqbGGIngfVBKUdzwzCysSp9gV6cTeLlj?=
 =?iso-8859-1?Q?Y1u+1clLRqI7EdEOH7zT4xNMON/IXaVIvqmyGela8KIodkY3wCUs/sDlnc?=
 =?iso-8859-1?Q?Z7ZyUvb74yWHxtUShP6s/Roags0Of30ZQFuG0J1qRwAqp8EoIYpFzg5GuM?=
 =?iso-8859-1?Q?sKRSin2QSj8V8fRfnM+7khY8fM9vvVx/94Azdp9W0V7Nk63kEb4qX0Ec+l?=
 =?iso-8859-1?Q?bIn3KDBJVCJ//eR4Q1z2syK7NjU/l2RLWbU5t6Iq10cBwxD1Ap+rdYMLqq?=
 =?iso-8859-1?Q?c9JG7h/rFPEK/2mO73Nb6U1PkFTckE9e3F/tOq+BX0B929LBP2RyFlWiXN?=
 =?iso-8859-1?Q?TvWC+MdbWsgWJwgW5EoQgMDCCAMRymjn0VD84xy3jzFFUQehQfeoLtTSNO?=
 =?iso-8859-1?Q?n2mOqIBoiv9/J3AqxbesJVLomOxNYS7ZCjBvFNjPmfb1R9k13uayw/9RfL?=
 =?iso-8859-1?Q?folAdTXUwzxkf0vNPQyfcMZ4xPE6XrPj65Y+uTocp0VnzorgGdWNWCCQ/M?=
 =?iso-8859-1?Q?53QP9VEJbkw6WOT1C1kEPUlEYPq8kw8Ro1N1k9sEuKT82y82qlGHE0bj2q?=
 =?iso-8859-1?Q?bBJnL4e0xrxoh5vTTJlgbJPiE2gOCY7JJVPcCRJ7i6K08DmDSgV+PFS5cj?=
 =?iso-8859-1?Q?YWRHzYNGUUq/5G1MqITR1oW7BkSiKYsGJKKwteX0X0wCneSo7UlwgM9ecM?=
 =?iso-8859-1?Q?Z+HFqwDAgJ1iGLNbzDqPoTBBp/EwA+b/d9qO0FJ04dQZI6k4gSDAMAJBec?=
 =?iso-8859-1?Q?66shCB3lrZmUYNDnErg/U7Fl9iQZ4BeAi9g8Wo1zUanAVmqL7Oy2IQz1y/?=
 =?iso-8859-1?Q?5BlhSQQSzthF51VQEXXGlbsMdgupJ4GrndpaGetfYFu8H1GCNJFJUBNl9A?=
 =?iso-8859-1?Q?GyWyG1g8V0UIDjR0IDzzQ8la6bdRmYdC7izFPC0gwhDMr/VqcpcBF/Jqn6?=
 =?iso-8859-1?Q?PMMg+UTOIbkSqOodE9FivgmxwMNd3bf/85xgs/DwvMzuk+ttZAT77uJRy3?=
 =?iso-8859-1?Q?o7pwG3JJk8u+RCTp9qRz2cOZGXiwmQ6atlXYKKArsgpX9ah9N+eThL++R2?=
 =?iso-8859-1?Q?cUeanoyOzx6e0DRg8Wt8JAeS6T2wycWbiMbs+cGnTogjF2pAyka3kUUFsJ?=
 =?iso-8859-1?Q?QNw5D9yfI5pEEDr1PnSfPyCr3tPolvOf+AYZS+2wa/OfeBZ8AzWdXZCENh?=
 =?iso-8859-1?Q?3bQf/OccYVWxwjqFcRaoXO?=
Content-Type: multipart/alternative;
 boundary="_000_AM0PR09MB2721EE485450B020EF146C85D35A2AM0PR09MB2721eurp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-e4bba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM0PR09MB2721.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 36302f7b-daf9-4245-9aaa-08df5ec4486a
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 18:08:43.1402 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR09MB8219
X-Mailman-Approved-At: Sun, 20 Dec 2026 20:17:58 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_AM0PR09MB2721EE485450B020EF146C85D35A2AM0PR09MB2721eurp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Gireesh,
While reviewing lcdbacklight_en() in board/bosch/guardian/board.c, I notice=
d that a brightness value of zero is converted to 99.
This makes the 0x02 branch in the following expression unreachable:
brightness !=3D 0 ? 0x0A : 0x02

According to the TPS65217 datasheet (Section 8.6.9, Table 9), these two val=
ues differ only in the ISINK_EN bit, which enables or disables the LED curr=
ent sinks.
Is it intentional that setting backlight_brightness=3D0 results in full bri=
ghtness, or should it disable the backlight?
If this is unintended, I would be happy to submit a patch.
Best regards,
Murat Timar


--_000_AM0PR09MB2721EE485450B020EF146C85D35A2AM0PR09MB2721eurp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
background-color: rgb(255, 255, 255); margin: 1em 0px; font-family: Calibri=
, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Hi Gireesh,</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
background-color: rgb(255, 255, 255); margin: 1em 0px; font-family: Calibri=
, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
While reviewing <code>lcdbacklight_en()</code> in <code>board/bosch/guardia=
n/board.c</code>, I noticed that a brightness value of zero is converted to=
 99.</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
background-color: rgb(255, 255, 255); margin: 1em 0px; font-family: Calibri=
, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
This makes the <code>0x02</code> branch in the following expression unreach=
able:</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
background-color: rgb(255, 255, 255); margin: 0px; font-family: Calibri, He=
lvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
brightness !=3D 0 ? 0x0A : 0x02&nbsp;</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
background-color: rgb(255, 255, 255); margin: 0px; font-family: Calibri, He=
lvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
background-color: rgb(255, 255, 255); margin: 0px; font-family: Calibri, He=
lvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
According to the TPS65217 datasheet (Section 8.6.9, Table 9), these two val=
ues differ only in the ISINK_EN bit, which enables or disables the LED curr=
ent sinks.</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
background-color: rgb(255, 255, 255); margin: 1em 0px; font-family: Calibri=
, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Is it intentional that setting backlight_brightness=3D0 results in full bri=
ghtness, or should it disable the backlight?</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
background-color: rgb(255, 255, 255); margin: 1em 0px; font-family: Calibri=
, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
If this is unintended, I would be happy to submit a patch.</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
background-color: rgb(255, 255, 255); margin: 1em 0px; font-family: Calibri=
, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Best regards,<br>
Murat Timar</div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Helvetica, san=
s-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
</body>
</html>

--_000_AM0PR09MB2721EE485450B020EF146C85D35A2AM0PR09MB2721eurp_--
