Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F47606A32F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 15:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ek/UiXIw;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dZf/Yqut
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F13BB40D41;
	Fri, 18 Dec 2026 15:54:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWVqKrEQEqRs; Fri, 18 Dec 2026 15:54:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D0C5F40C96
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797609251;
	b=Ctg/Vt2hkZNcuMohPGHoGp4g1mG1V0E1XNMjhTmQDhQ1PS5fVVyQMNHbMnu3tAoS7rqm
	 6UzGRYE/LLdHMIsS+wcLLggeze3ibPcCH2kfXZQoBFq4/lfcmLY1/NLWB4wDOl4+cuKeo
	 3noBmqsnGbM5wcgEVLD59QShPE5Z93EhIqJo3TQUYY7fXx7BE/ke5rwXNqV48gCtA/VNW
	 5vvO0zf64MtPkef1/5c83j9UG/zaxrSEZogoKCqaUFjFbJR8sl+O2u8N1UEEjWGP1wjBC
	 ZBKB3hkOmhYQcT5neCmpgelTN/hnojSCY7wVfYw3IS9QF4v7ibOj1oVHXKraYhYTOwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797609251;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pPHXx2yvR3MZ2tGQ/ecQlPDy64QYK+B0Aq9hn9r21Dk=;
	b=JfVx0mlh8ezF8JF2YGknLIdB0sciiZTRO6uggE+yFlxSEkFxzyBxxcnKMbrBPG6+RAtN
	 jCHMoWNQzpCbutR7Hhjc6PYvQ9hAuL0We5n1JwdkBjJStUEEkXIh9Ak8mZ6pT81EXHn98
	 ljPs0YD/mgrPNlWlomgTL8z3qshz5sWEq+KDOeMbGbQv0Ar4TH/1hwoJ9dnpMyOeugXem
	 qcWi90tqPFahtpqvZodY/oCjDVpRtaVLyDBZa2hAs4fh0hPPOl56/rbWK/oHgGFIwbNLz
	 dkS/R9x7WJxBAZcpEKLSoNrBYGj1GC/GXEN3+8X4R0PJX6nKHpnXxLN67U6deM+0uaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797609250;
	bh=pPHXx2yvR3MZ2tGQ/ecQlPDy64QYK+B0Aq9hn9r21Dk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ek/UiXIw+Ac19vMz1SFOb1qcfl/NbiZdzuSuzrFxNJbwP1aV9sJPO08gvVdLyiD7g
	 eC+Qq19SLNejoLpfWkVBbSbZDNrV9AphbRsT2inJ/u3LRmE18TGPfIYPvcfW1X/+pF
	 w+ofJjJcJMO6X2dgD19wW7mMqZ3AUzVKXT+EuGpGbb+MMkZPeXr3ZY5hMv1cOmoKHR
	 tJjExzZ85Zpjb5Rp+1+gnIav4J+PJ/iHenFmc0LFbOtPqkanvRohXJzonbCFqLCT2i
	 iA/x/He4Pr/3nkdwIAIsHvis1y46AgS/P/Ph2LC5y1HWIp3wsvpK5YFNfaPGmHQ1Bb
	 uVpfb4tKG+bRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D0C5F40C96;
	Fri, 18 Dec 2026 15:54:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D96B32B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:54:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CAFA182335
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:54:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xxDAbnUKGdPT for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:54:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 46DB682330
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=dZf/Yqut
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 46DB682330
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:54:07 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C0075C072BB;
 Fri, 18 Dec 2026 15:54:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id ABD586044E;
 Fri, 18 Dec 2026 15:54:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4B03F103C195B; Fri, 18 Dec 2026 16:53:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797609239; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=pPHXx2yvR3MZ2tGQ/ecQlPDy64QYK+B0Aq9hn9r21Dk=;
 b=dZf/YqutI7JgrTA2RfUq7+vhttncl7LDSwdwcKjHUFnpcnxiS/zqUg20WVLhPWwZHqUL9H
 iYfYIOekHEocjCuAUprTwH/3KrdI6xyUsHwMHDrbUvLBTnI2QhSzIxi49omvCtCatmM4AR
 cj+dLLoATHmPrt6DdAai/OEDaFRkm/wa4mwnEDmrub9I42W+CUMOpPnv5H8Ab+w/ypZCfY
 CN2p2Vm/qCdJQedrPyqbwl7O7iExytQmWU6OXEboOZCzv2SAQ7zQMntdMZx44eWACjORvt
 e+WjVovUEES+xFQEm5n2Z5BU7xqrLM9ec4ZqLQ+1qw+qhP7fhvaTb+t6MwWGFQ==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 George McCollister <george.mccollister@konsulko.com>,
 Bharat Bhushan <bbhushan2@marvell.com>,
 Suneel Garapati <sgarapati@marvell.com>,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
Subject: [PATCH] pci: keep following the ARI chain behind single-child bridges
Date: Fri, 18 Dec 2026 16:53:51 +0100
Message-ID: <20261218155351.867337-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARI (Alternative Routing-ID Interpretation) lets a PCIe device have up
to 256 functions instead of 8, by using the 5 bits of the device number
as extra function bits.

Commit fbde868ba4aa ("pci: skip unnecessary PCIe scanning") made the
scan skip every device number above 0 behind a bridge that can only
have one child. With ARI, functions 8 and above of that single child
have a non-zero device number, so they are no longer found.

Instead of skipping these bdf one by one, stop the scan after device 0
on such a bus, and move the 'end' value forward each time the ARI
capability points to a next function that lies beyond it.

This was found on CN10K while implementing the networking driver but
should also impact Octeon TX and Octeon TX2, however I couldn't test on
these platforms.

Fixes: fbde868ba4aa ("pci: skip unnecessary PCIe scanning")
Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/pci/pci-uclass.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pci-uclass.c b/drivers/pci/pci-uclass.c
index f4ce630118f..af51163d260 100644
--- a/drivers/pci/pci-uclass.c
+++ b/drivers/pci/pci-uclass.c
@@ -956,7 +956,8 @@ int pci_bind_bus_devices(struct udevice *bus)
 	int ret;
 
 	found_multi = false;
-	end = PCI_BDF(dev_seq(bus), PCI_MAX_PCI_DEVICES - 1,
+	end = PCI_BDF(dev_seq(bus),
+		      only_one_child(bus) ? 0 : PCI_MAX_PCI_DEVICES - 1,
 		      PCI_MAX_PCI_FUNCTIONS - 1);
 	for (bdf = PCI_BDF(dev_seq(bus), 0, 0); bdf <= end;
 	     bdf += PCI_BDF(0, 0, 1)) {
@@ -969,9 +970,6 @@ int pci_bind_bus_devices(struct udevice *bus)
 		if (PCI_FUNC(bdf) && !found_multi)
 			continue;
 
-		if (only_one_child(bus) && (PCI_DEV(bdf) > 0))
-			continue;
-
 		/* Check only the first access, we don't expect problems */
 		ret = pci_bus_read_config(bus, bdf, PCI_VENDOR_ID, &vendor,
 					  PCI_SIZE_16);
@@ -1049,6 +1047,8 @@ int pci_bind_bus_devices(struct udevice *bus)
 					bdf = PCI_BDF(PCI_BUS(bdf),
 						      PCI_DEV(ari_cap),
 						      PCI_FUNC(ari_cap));
+					if (bdf > end)
+						end = bdf;
 					bdf = bdf - 0x100;
 				}
 			}
-- 
2.56.1

