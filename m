Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CD3606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ut63MAI2;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=FghoXJMb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B59540B2A;
	Wed, 23 Dec 2026 14:17:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2w8bmyhWsxWR; Wed, 23 Dec 2026 14:17:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9C9F040B1C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035445;
	b=kcZnj3GeHqSJXHq8TcI+kkX6L16X9Dxh3dYPbevuQjTIGnM1LjgNuGqSLhJF7UjXcCos
	 Ry6qnGI0ppVlOTRJNBpY7azmIRP6WBMRrbqqdE4h4IxxIJcrD8v7JZy7j2REsMc2FGRBF
	 qDXWmi6iwBJf4itb7bbQWFZfwuZu4ejrAp1TCZTCaz+mEjvuabdvphYzhK9ABpW5YCXpM
	 3Zq3wjWDhrKO97ZcLoJsjZ1fJdbJaCJpyGy3UIs6NxXOYFTahIlvN5bxWMDhPAhGMjmkf
	 nT8CM1fjrD9K8sInzL9LSk+mkfGqv1ReRMspxVDtxjylT99G5ToyGQxiSCOcdBKx4SA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6W/nLdRbMCPPncQBiR65/D4d+/nKHZuB1ZVQ6hI1Hzg=;
	b=WOd77WCRcPVWWLH2AjjHw/VlgAHCIejPm0CEKERS2Bcj71JdO2PesPaLKhJMrVPcXcLX
	 c1P9m748eLSO7ZGzDXFAG2KQBiHMC3FKftjtak9qY6Ip63uiBN4mKaL8yoghzUqe3LKvu
	 IWcMOTl56z5rjsptMc4JAR1JI6UwYhg4JXM8EE7KAHVD65t9MGVfvL/V11vDjD2naW71R
	 QyMYCIGzUweI5vAKXDniXpZY1mffk54ULifIb28+rh2sECgyhLZuKzvomRfM41g4FOJYs
	 i15tAFCWbAuakQ3+V2D6rHOxM94QVOVRT24G1SYDADeeFSQakvT2iZVfnMzOqfUwh1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=FghoXJMb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035445;
	bh=6W/nLdRbMCPPncQBiR65/D4d+/nKHZuB1ZVQ6hI1Hzg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ut63MAI29GqyI/59W5PR0982mHPec6IMJWGaSxJ/7rlE5pELaXw2raUwqhi6vxFwk
	 2JCFhST0QR6Lgi9q5SdcNL7lMTF+dc8Ljt4Muzq6jQlkysh22WJ4XzUDo+H1axW1R6
	 kuLXB8clhyPUy2Rgt8suMhozwZJXmfbsUvh/EeL5LaneDcgyoyDdHOnlQiVYMGrb6o
	 ptsP5c/0AxCGVfP7203r/6FjogNZJ3bbRzkTc/Sr7oSlTxdNd5HKWzbO5LUEUu8uet
	 yOU+8rYIXGpSquqp+ug4M49E29l25yUa7wglavJI+IoCho0SL8AtDyOLz7YxMvJEYY
	 jG5H5LmmKeLcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C9F040B1C;
	Wed, 23 Dec 2026 14:17:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BFFAC352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A5EC840B2A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id beljJARmczW4 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 076B740B0A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=116.203.77.234
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.203.77.234;
 helo=mail.fris.de; envelope-from=frieder@fris.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256
 header.s=mail header.b=FghoXJMb
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 076B740B0A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:21 +0000 (UTC)
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
 t=1798035438;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6W/nLdRbMCPPncQBiR65/D4d+/nKHZuB1ZVQ6hI1Hzg=;
 b=FghoXJMbQHU45WUGS7AH9+m/aeuk3wxVtsY3Mf1qfNfD8KSX06Nlyeb+ih4d5/K+QoxbSD
 3Q8Cq1ROqJyXgtNHqIfTOdu0yOUwZEMn7ZwIvf4nsdHH5wMXszWETGBZ5tiYZrIe5oNo5E
 NG8fkG0xTDBQfRuu61Z6j3ehpp6KkSQ2nIBfhhXNpNw+Lh0JEBuzYNCmVZOygjyPvdbWr6
 LoLC7QV+aqsB/6QsztN1OWLk7Uo+moRKESngtNQ566wfc0FcJPZZHjgyUqZ0sccz+Y7Y70
 /8gemQTw+J/IrkVjy7E32FkJGHtfdZGLODMQOWmK3S8JgTbxDWGBfV5Hnt7DcA==
Date: Wed, 23 Dec 2026 15:16:50 +0100
Subject: [PATCH 4/5] sysinfo: smbios: Probe without cache and processor
 information
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-smbios-fw-inventory-v1-4-6adc9ce5b9e4@kontron.com>
References: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
In-Reply-To: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
To: u-boot@lists.u-boot-project.org, Adriana Nicolae <adriana@arista.com>
Cc: Tom Rini <trini@konsulko.com>, Raymond Mao <raymondmaoca@gmail.com>, 
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Vincent Jardin <vjardin@free.fr>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Frieder Schrempf <frieder.schrempf@kontron.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2310;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=Of8zeq5dnop8WbHzSHUSCUYUQf6O7vKnwK7RSB/Eclo=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVv7+psHNVnXrBdvFlz+yXdZt8znBaf/y2j1f9EtO3jrE
 s9VboXcjlIWBjEuBlkxRRYpfovXtmaxPvLHqqNg5rAygQxh4OIUgIkktTIyPPG5sHaiMu+stkmn
 T+h9ik7bon+ST7tT9KUW15xbzJ8aWRn++9no8/C3TVJIEd2w5mA3i43tub91WgW3v+m03fetU1J
 hAwA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frieder Schrempf <frieder.schrempf@kontron.com>

The probe of the SMBIOS sysinfo driver fails with -ENOSYS when
sysinfo_get_cache_info() reports no cache level. Only armv8 implements
it, so on all other architectures, such as armv7, the device never
probes. uclass_first_device() then finds no sysinfo device and
write_smbios_table() ignores the "smbios" node, including all values
from the devicetree.

Probe the device without cache information, with no cache level.
SYSID_SM_CACHE_LEVEL already reports -ENOSYS in that case.

Without processor information, priv->t4 stays NULL, and the getters
for the processor values dereference it. Report these values as not
available instead, as for the other values the driver does not have.

Fixes: ce562b42ce09 ("sysinfo: Add sysinfo driver and data structure for smbios")
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
---
 drivers/sysinfo/smbios.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/sysinfo/smbios.c b/drivers/sysinfo/smbios.c
index ff5873c940e..2ab0fd11438 100644
--- a/drivers/sysinfo/smbios.c
+++ b/drivers/sysinfo/smbios.c
@@ -81,7 +81,8 @@ static int sysinfo_plat_get_str(struct udevice *dev, int id,
 
 	switch (id) {
 	case SYSID_SM_PROCESSOR_MANUFACT:
-		str = priv->t4->manufacturer;
+		if (priv->t4)
+			str = priv->t4->manufacturer;
 		break;
 	default:
 		break;
@@ -130,6 +131,17 @@ static int sysinfo_plat_get_int(struct udevice *dev, int id, int *val)
 		return -ENOSYS;
 	}
 
+	switch (id) {
+	case SYSID_SM_PROCESSOR_CORE_CNT:
+	case SYSID_SM_PROCESSOR_CORE_EN:
+	case SYSID_SM_PROCESSOR_CHARA:
+		if (!priv->t4)
+			return -ENOSYS;
+		break;
+	default:
+		break;
+	}
+
 	switch (id) {
 	case SYSID_SM_PROCESSOR_CORE_CNT:
 		*val = priv->t4->core_count;
@@ -159,6 +171,8 @@ static int sysinfo_plat_get_data(struct udevice *dev, int id, void **buf,
 
 	switch (id) {
 	case SYSID_SM_PROCESSOR_ID:
+		if (!priv->t4)
+			return -EOPNOTSUPP;
 		*buf = priv->t4->id;
 		*size = sizeof(priv->t4->id);
 		break;
@@ -226,9 +240,6 @@ static int sysinfo_plat_probe(struct udevice *dev)
 		}
 		smbios_cache_info_dump(&priv->t7[level]);
 	}
-	if (!level) /* no cache detected */
-		return -ENOSYS;
-
 	priv->cache_level = level;
 
 	return 0;

-- 
2.56.1

