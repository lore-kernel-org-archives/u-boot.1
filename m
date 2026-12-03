Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A601606A33D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iI9AI2rm;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=B46pS0Ff
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 23D9F615A6;
	Thu,  3 Dec 2026 14:04:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0mLwDCh9u0O5; Thu,  3 Dec 2026 14:04:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 75BB5615B5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306663;
	b=hTnZt3Tz9xb8eLMSGCKwnN2+Y4VmnXPguFWWxD9gpNEuCJUp75fExKWmO77kaKkLxoOv
	 AaLXlhl11vRQetdOvcMLcpFoYhGP/ba5CdDsQfCElfHqga+HgmeadqOcfI3iN60PDvUJv
	 3ZAAlADaXzo8fE4pmXJ4mzNtbCViHqyqgCPsgE5rOTeVeJEhyOCuJJCSTJReCEIghWUbb
	 xknBkzca1ju/Xd8n5E7k+pSll0mWJpsA/TYk33nVobmDKEpnKBx+SOMFWMs3eVgMwJnso
	 mWEqNHJCa+D/I0OvenfEnmt20pHIJ79ciCwSjGq+edXQMFaD4Gsz9w8DLWVy5sFVhfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TpCVMBmsQd5vtUeXYf1Ccag2WVxLU4RBRUBWkUsQs6w=;
	b=QDGcoN2PeC4iunhFrzPbENqFPEUEaM30f+TTlK5xfC+wJN6xYzSofFWrcvOqvgHFlINa
	 8GhsWUTTxlAy9nmmgZ7gUBd+If4aJBra4I0eQcKJmhhSHS66FaE7BmrC1JrR0UTUJ/BMc
	 WKPQywCGrJjEj/9KzuzD1vsKgoZPHXTbPgOP//5BHpi8dASgy6nB5a6nCS4LTB1k/KOJ3
	 doeXc+piC7zjil3LrwRs8ltgsoeEdx+iMY2qWf0wgfCayw5qEeASwV/71XN6jlDCVDFyy
	 mL517wMd9vaM0MPvVK25LLyVoMYR3/8ySN4LzEuht8Eeki9VN60aEbNqNpu2kGnQe0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=B46pS0Ff;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306663;
	bh=TpCVMBmsQd5vtUeXYf1Ccag2WVxLU4RBRUBWkUsQs6w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iI9AI2rmbNLBf+rPvuvbG4FEACz6zmRYfuX70e5aV2XEfaaEjPxmEChIq7777zAAE
	 gy8LdstSwDHAl//0alYGJLTC78bGswF+uAwU167J9sP+4nseD//8SbIzj5LiHVUeli
	 CAEiWx3TKcIjStshj8rAg+Y8gSVRIqw3m7//X4nMSjCZDOID5t7XNkfPvdBf4Sd5Ph
	 5Ig3N0JSPC6DPlfE5yUAvErU/EkMX5xheurgh1DoxE4fJ/NzzG9Vn97JmZwDvcGirL
	 LxgOHwyu8dKgpcU4DYxvyHCWEJqVt2Pwn2ne7XtOwbtymcFZoYKag4cSfWe1gCRuZQ
	 7bMbpOR1J9aWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 75BB5615B5;
	Thu,  3 Dec 2026 14:04:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D1D9D109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C166C61B07
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zuwDj3sYnwC5 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B0300615AC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:fff0::190f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:fff0::190f; helo=smtp-190f.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=B46pS0Ff
Received: from smtp-190f.mail.infomaniak.ch (smtp-190f.mail.infomaniak.ch
 [IPv6:2001:1600:19:fff0::190f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B0300615AC
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:14 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZh5gHnz17qV;
 Thu,  3 Dec 2026 15:04:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306652;
 bh=TpCVMBmsQd5vtUeXYf1Ccag2WVxLU4RBRUBWkUsQs6w=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=B46pS0Ff46ITayteHYHGF8mSUQTDJM4eJrHZ9FSywvNPbuEsfL876Kq10/fWZYYCj
 MHjxBPmDYaco5XQ01n554KpPfB6MZKZ4pq74Ex+9GTYGcLKqJiGXntVWJ8d1lwni+S
 Ag4qPxSTj4MDKNK5inwj/jcbyPnPG4wvaOpBXdnUtMCIw7H3ltn6RWvBTbLv4BO8Qm
 tD4aGWRg9EL1BP1rSa1RZf4bvCpaPiuTi4QiiAuZacglJyFzMw1AXi3XGVNas2zcaf
 oGWKSp60MD7iGOK0T8eVGwrURlJz/J7bMjgh5uxmzhZqwvsXPUb9i8CKShHIlh1j3n
 BkFUALBjokO5Q==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZg402dzfRG; Thu,  3 Dec 2026 15:04:11 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:41 +0100
Subject: [PATCH 03/10] binman: test: skip testCompressDtbPrependLength when
 lz4 is not available
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-binman-test-misc-v1-3-eb7dcb980c12@cherry.de>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
In-Reply-To: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
To: u-boot@lists.u-boot-project.org, 
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

fdt/compress_dtb_prepend_length.dts requests lz4 compression so we need
to make sure the tool is available otherwise the test will fail.

Skip the test when lz4 is not available.

Fixes: 6aa8000e7400 ("binman: Add length header attribute to dtb entry")
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 849b3260ee34..9d0deed2f07a 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -6291,6 +6291,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
 
     def testCompressDtbPrependLength(self):
         """Test that compress with length header works as expected"""
+        self._CheckLz4()
         data = self._DoReadFileRealDtb('fdt/compress_dtb_prepend_length.dts')
         image = control.images['image']
         entries = image.GetEntries()

-- 
2.56.1

