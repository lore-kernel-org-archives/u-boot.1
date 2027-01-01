Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCE9606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 14:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=C0aq4yxQ;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vqjpbUzi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3E2F60668;
	Fri,  1 Jan 2027 14:12:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IOu3HxHdAIRd; Fri,  1 Jan 2027 14:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 87CE060727
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798812771;
	b=n25rv3DC9yN73Sdfw/I2KxMlLwN3uBbDez/EOs9JOjbWCIoFdRZOhzx9fcCRnh/ir6R9
	 CaE8B3Mymaa6Bwo/lOurbslHKnO0ORyXVWbyIeXD591LHLevytYiFtbDB9irO57kugUzM
	 kiB8XCFk6tIvxsTcmX3u/HczmnnoRSrZc/coEWQpgtaYFTr8RYZQOw6R11VftXCZch/Do
	 pWytg9t9b6WFvcLV8HHoV1QOVxVLkCu90iRmURodi+vasz4YQrvuC6BBOi1Qzwe54cu3y
	 JuLHSvr2tiz9vy2xLBroiKrIet2QO7p/IUeTr2KMTPITxc4FbbX1AKW/jE4XY3ta8nA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798812771;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:Feedback-ID:
	 X-Pm-Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yBlm4UA7agNpT9mo7grC062qvOWpzdJMqLTlfednjwk=;
	b=ZKMhVQCXD4CfW1KvjAdrEhdwB1J9gkgI1bvX6nOFs40oUA0mffH3J7ZuCpPwRxBhrBwQ
	 ZX+JJN1QA0y1wsBMlyVD0vip5cCa4u4a1FkJIHP4U7kqoYJJ1xXlbYEHyWNHMr/zKM+yx
	 hY/QxKUWr7NFLwUQ4aNREW4pyspm9S7gl8WDs3caAwJxwP2WSYJ7Dk28wSTE9Qk+HV0k/
	 kgKZ2LlSUhBkCSM8lp94EWcUj/tu/eQ3/Pf9kli0ALAHTY9VaidY52VIz5m7JEP8wBhJ1
	 D2qhTScg3++G0IkqNcQDb8Whp19w7Jiee/7yk6R1EHVTonPkVULuNMj0CGEDnhuNjPQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798812771;
	bh=yBlm4UA7agNpT9mo7grC062qvOWpzdJMqLTlfednjwk=;
	h=Date:To:From:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=C0aq4yxQQWmz8+Y9+9LzDWaKM7fKHGmvWGTM8Ncioydd69XGiqaQBgmbFimHZXZUb
	 KBX7yu3aJmsjqv/nJIRUboq1oHm71jCXJIf7NK7ylk8aCFggw5gDqVy8JsBcUfbHMY
	 jsBHHNTu85kV3WCLn+b3blGmMcn2zHvr83otUonXhC6EOnXUtfoMK+SHW97NPV4ggK
	 pZusTyEcmfwz0pD9E8iGmb5KHkeISBZoi/b1tp2IVsg87Mw3Uogx0YjYKQ4zjrJEpp
	 8RGpofZuoNhXszOH+SLMPGSQPQsC+C3r5dRyKPyUcT53Qqy71ubzJSIjnHpgqhZm1t
	 T7CWxge4E7UPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87CE060727;
	Fri,  1 Jan 2027 14:12:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B746960
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 12:51:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E5354408A2
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 12:51:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WQ3eSpzSwDmk for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 12:51:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1ABB840872
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=109.224.244.17
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=109.224.244.17;
 helo=mail-24417.protonmail.ch; envelope-from=dcunial@proton.me;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=proton.me
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=protonmail2 header.b=vqjpbUzi
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch
 [109.224.244.17])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1ABB840872
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 12:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1798807901; x=1799067101;
 bh=yBlm4UA7agNpT9mo7grC062qvOWpzdJMqLTlfednjwk=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=vqjpbUzizHk+ux2qHMrn/23gupLyQ3Dyldig1ktFH7uDptTEMbvbudDL0qynD7ULz
 ftAKEeZuBWhAG9AdtYSTH3V9D7E0+YOvyg2kAK33R292KX7tVviMAUoWUdw4jiynru
 uGGiubMixkDvbHU2x+2PH/B3huu8lvojx45qrd2G1dd+o21Bfnkh4CG0qFJBR/OxfA
 s+GMIhVX9ygNuNyA1RXYrOVSC6IxAWUYB6vcMYGOaZTWGxol+4oDb+PBe9Cgfd8dXb
 ndHQM4Cy9Svj5w7jGZqUu/FcaR0tJ+dzN5ocWbbapY9+Ipp5vA10QXsEDXHB/pQ4hV
 VU8vwxXevhaug==
Date: Fri, 01 Jan 2027 12:51:37 +0000
To: u-boot@lists.u-boot-project.org
From: Davide Cunial <dcunial@proton.me>
Cc: marex@nabladev.com, epsi@gmx.de, Davide Cunial <dcunial@proton.me>,
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH] net: dwc_eth_qos: keep the node of a fixed-link PHY
Message-ID: <20270101125123.942494-1-dcunial@proton.me>
Feedback-ID: 65838076:user:proton
X-Pm-Message-ID: 4a363a447c6138b1bd1974607f87d9a3b8f3094d
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 01 Jan 2027 14:12:49 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a fixed link, fixed_phy_create() and phy_connect() set phydev->node
to the node that describes it. eqos_start() then overwrites it with
eqos->phy_of_node, which only eqos_get_phy_addr() sets, from phy-handle.
On a live tree the node becomes invalid, and as fixed_phy_create() leaves
phydev->dev NULL, fixedphy_config() dereferences it ("Synchronous Abort",
far 0x90, at the first dhcp). On a flat tree it reads offset 0, the root
node, and stops with "no/invalid <fixed-link> property".

Set the node from phy-handle only if the PHY has none yet, as zynq_gem
does.

Fixes: 96d58ecac89e ("Let the EQoS in imx8mp handle fixed-phy too.")
Signed-off-by: Davide Cunial <dcunial@proton.me>
---
 drivers/net/dwc_eth_qos.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dwc_eth_qos.c b/drivers/net/dwc_eth_qos.c
index 87390761..30ad4922 100644
--- a/drivers/net/dwc_eth_qos.c
+++ b/drivers/net/dwc_eth_qos.c
@@ -749,7 +749,8 @@ static int eqos_start(struct udevice *dev)
 =09=09=09}
 =09=09}
=20
-=09=09eqos->phy->node =3D eqos->phy_of_node;
+=09=09if (!ofnode_valid(eqos->phy->node))
+=09=09=09eqos->phy->node =3D eqos->phy_of_node;
 =09=09ret =3D phy_config(eqos->phy);
 =09=09if (ret < 0) {
 =09=09=09pr_err("phy_config() failed: %d\n", ret);
--=20
2.98.0


