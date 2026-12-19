Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52988606A332
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 22:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qlf+p90p;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=PBmmzwcn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2539B60651;
	Sat, 19 Dec 2026 22:15:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fhUg9fix-3aV; Sat, 19 Dec 2026 22:15:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 68A9860644
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797718504;
	b=lAZtfeuiLeqTFLSEGhYI4yk/3b28P5nNRrvNz+CbEfMRLiUs5ptucN64DpvIEw0q/iyn
	 PwK7WWY3h3xxs0jkdZN82vmDwBiS/p7Sb+QkhvhIWUqZZI02rFmqjXDWmRfamhwLf6vIf
	 rugKGUvufhESvIjoykyqFHxLH0GKxGUjWX39Xw3Tp3q3VQwpPBKV19Wcau4ACDepkoawL
	 H/kJhoLncb3sdOBtHNNuwHa+L65q7mrQ2jO1uLpUropLKRteMQIAtXQGNf6bkk256olhJ
	 G5qScFF6gc3NhctD/z8WBxYnA8XZHMDsIcLi2HKSOzro9C426z/cltu7JpKU84HhY6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718504;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nOp0xsIlReJftGYt3VtOzfssAX3lLfs4DVraQnFiaJw=;
	b=g72XZiDtU6UoC9XA8UNJijsNERZqqxtBE7Dshvl038fkL3/8DhXmoTitew5g0UmSOz0j
	 l48rMRUD8ChQddhx4xyA90OuatJilt5/VJB+qpqZhokjf2QPWhlOCkaT+LMDhl3YBMYgg
	 +WyS/wL6+tJSOv34q6i91zib2g8DLbIVuavddis0e7LYvSILnNciQSUF290BaIO0BYmxP
	 LxOMO64RfJ2ErK7DbREotw+bdSpCenFsRIqRCUAzDiyxVYI8rGy81C4RY4mfEuwt3LCCD
	 n/It3KD2DwQLU4umMPHBFYufEBTR1o/O0CRqdbjlmhFrDDeN0gIPwK1cOYIdSjIDrRg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797718504;
	bh=nOp0xsIlReJftGYt3VtOzfssAX3lLfs4DVraQnFiaJw=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qlf+p90pl1xJsqsk1p6aYoV1xDlqvYIrguh6e1FSK9Fxbuhz3eysVJPs33YfTXFrQ
	 X5nEDPIIaaE0kaURc/f5AG1VzHnHt2KwN6wEDwYT8QMAAFGe+BzzPM2ZMTFSW17H4S
	 KaJhpU3SybIc+pJr7vhhFDI9zYdZIFyNXBjMMWluR1kAHxm49FOvhazFoUXSgWbpEr
	 Dk47d/IPAeG8rb2xpXUG5DA2xd2VC58Wvdp1mI33jlyS3fskz/AXJbsotvHs8NjBLa
	 4dEMTRO6P+9Zqb8x3tzWxgI+464RHfxWeLw6aGTnWijyCNWaXd50bM1qxmI9Vnxhlt
	 hV/aOUfm6p6qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 68A9860644;
	Sat, 19 Dec 2026 22:15:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 81AF5F3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:15:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6720340B6F
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:15:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tp-Fnjunri1x for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 22:14:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8BF3C40B67
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=PBmmzwcn
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8BF3C40B67
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:14:59 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-865e37abe77so2095340a34.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797718498; x=1798323298;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nOp0xsIlReJftGYt3VtOzfssAX3lLfs4DVraQnFiaJw=;
 b=PBmmzwcnwYyAm69o2yX+gbAIPKShuFkftBierhd8HRiDTmR6z/6wQxZepY4mGuFULJ
 OxMHR82nyeuOSb4uEjSloxCO5DHg4El3+dYLsyNFyDvRANec8ZjwihZZnvSMGNAQygZp
 FCR9H+lGdOGi7Y58jlMUPQ1/HpNhfM7MWc2Q8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797718498; x=1798323298;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nOp0xsIlReJftGYt3VtOzfssAX3lLfs4DVraQnFiaJw=;
 b=Nmyg+VnqbBLB23Inc7Od3AFKQuG74K0oZWETuJ0jOrMY9Zkn8GKPSZDr0tw+durgxu
 mksOX8a1aUdU3xNYBuwPEtSR7Ssy3Q0lPiPwpHm9R8HZZg3SKIHlKHgjUUezmlzk0LbD
 RHBrLy0C+m+FyDCTbKITLNTWDafGR3DrbzZaRVUjwB9AGbP8I6bAiq2/2s6nbWj71ssw
 k1HnXk4lB2TNTdFQuPL5yn2Q9+fRRBnqUtXfdBoqOUiJHqKABPu2YLTd97u4PwV1IOGf
 5JqkjJItrw+h5XfwTksI1RHzNj6zETcpOowulVFOOWRGUQRoy6hv3l1KI+3ph3Umu/fL
 c3kw==
X-Gm-Message-State: AB4q+uFtqscMTrWkLXA4SiS5kKE567SSH5va4pYp/z4Mw39plAKS9+lX
 DyBWEwixJ32dqQpkw4DumQkfICD0vD21FbqYBo2C0KSN/V8kDgfQEZAHHnPQEtkrhFN2vT6MIJB
 6PjM1O1yZ7nXX
X-Gm-Gg: AZFdTZfmC/cpPooA0Yjh2cJplT9p8/6zg/as6JFP5KPlv4PKPe5HjB9xSWCc0z5+w94
 C4oTFt/ONXQgQ6hJ52Q80jSxxsEHgQZgXCm2xm2hPcsWifHRlY7X4ig9B0hbW8eMCTxMgtWVV1Y
 cfpsIuaSLZQyXoNPGOEcplBa3CAjBUwLUV0HVaoF8zefK4eZ9q4cS30C/dJhNEeGy0Is6GuXJ9w
 NpaonFOAOYmVVLDy1LxT/A6PnfmAYdhHyW2+fdRgOMjAOWh9+XtBStGu/ZTe2SZ7RWIXQMkrbML
 IWP3B6d5ZEPRIo24HDpvxfGr7VcDiE6KAftCOnBf2lcNnn38TnJLSO1OPEOodxQApp27KQugmYQ
 txpdzdDVazt6dP23b5pgABX0c51SBBypPNPT/uRT6TYmrWh7i3qapUP9RVhyUn16saNa5V3WrNX
 m/yrR4nzCcjuRps+N4xrTLnb30aGssBEdnCsIVpbx4gJ2owJG/1KBM0t43Oo+pBNTd2bffqpQLQ
 cbd9Tp5YhfJkJDF9iL67fB8p39l4fPWh3pM5bHhq2DfblPjajl84lFDVq5CQnjQYXqeX64I0AzY
 Qp7qwb0I3DIKwrfLl80Tu4aBfVkVabt4wWH0pBcv8pAlCB5Q6Mvn1HXmKIYHk+i2iNGuxlarth1
 zENxGM4DWdQlb2pbDu++y0liOpIqA4I50u5Xp5JoIKyz9RolDbVcdp2UdnrFMDRrcL3bBK5+VWF
 ErEKDS8JajqTjyDijtWbVqiCfeoj4PglxjnxbzDlSiYrgrIN0/8Aoaud93WFX6I3lw+yN7CwCCZ
 wkn
X-Received: by 2002:a05:6830:2e11:b0:819:1804:d208 with SMTP id
 46e09a7af769-8664ba7cd1dmr2347876a34.13.1797718498039; 
 Sat, 19 Dec 2026 14:14:58 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d21cd6fsm3014110a34.25.2026.12.19.14.14.57
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 14:14:57 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 1/2] Azure CI: Add missing "set -e" in some jobs
Date: Sat, 19 Dec 2026 16:12:40 -0600
Message-ID: <20261219221453.2285884-2-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219221453.2285884-1-trini@konsulko.com>
References: <20261219221453.2285884-1-trini@konsulko.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

A behavior difference between Gitlab and Azure is that in Gitlab scripts
default to "set -e" being true, while in Azure they do not. This in turn
means that all jobs need to set this themselves. Most of our Azure jobs
had been, but a few did not. Add this to the jobs which were missing it.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
 .azure-pipelines.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.azure-pipelines.yml b/.azure-pipelines.yml
index bff895462658..8d86a6f9537b 100644
--- a/.azure-pipelines.yml
+++ b/.azure-pipelines.yml
@@ -51,6 +51,7 @@ stages:
       - script: brew install make ossp-uuid
         displayName: Brew install dependencies
       - script: |
+          set -e
           gmake tools-only_config tools-only \
             HOSTCFLAGS="-I/usr/local/opt/openssl@1.1/include" \
             HOSTLDFLAGS="-L/usr/local/opt/openssl@1.1/lib" \
@@ -98,6 +99,7 @@ stages:
       options: $(container_option)
     steps:
       - script: |
+          set -e
           ./tools/buildman/buildman --maintainer-check
           ./scripts/check_maintainers_files.sh
 
@@ -110,6 +112,7 @@ stages:
       options: $(container_option)
     steps:
       - script: |
+          set -e
           # Allow pipefail because of how we use 'yes' here.
           set +o pipefail;
           yes 0 | make allyesconfig oldconfig all -j$(nproc)
@@ -200,6 +203,7 @@ stages:
       options: $(container_option)
     steps:
       - script: |
+          set -e
           BMANARGS="-o /tmp --dry-run -v"
           # First get the total number of boards
           total=$(tools/buildman/buildman ${BMANARGS} | grep "Total boards to build for each commit" | cut -d ' ' -f 8)
-- 
2.43.0

