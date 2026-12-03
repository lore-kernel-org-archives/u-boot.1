Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91169606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 05:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I9dPxuz2;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MiHgK/Oi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6873E85A06;
	Thu,  3 Dec 2026 05:03:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rm57pTFe4oDt; Thu,  3 Dec 2026 05:03:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A12EA859B9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796274232;
	b=kgjFchYdjmldOWc7lqK1zxi63L6jDYVwVskHWdZUPlUvt4VsQYdmLQ6FHwpFvcbaSwLj
	 cNOGwYoi0PkuWACefgq3Cc/bc2FAeiGh/J+VnDV0skwrRmUt/s7vsvApe9g4GWQvGz7Ak
	 GhUBbCuuQGqDskjQOyg+Bo12U+nKPIirqqTzL3lZ1x2DwYAU+IOdvzemHSdrb+ZKECtEs
	 OJoXv+UeBXf4FFR7IiJi9yCcOA9DTxErzRkOxrXI/EyGy5fXMDl0eQHyGPUYjemFA5NcX
	 BF/WEEY1u7+DffUJnT7k9B7SGrdrWp/4CjYx6OyUVf4WvasyBjTo0tjiU3nf8HLzpgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796274232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:To:
	 Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=He9FCgyTsrNEAg5Oz6uUWAvG02MUkluxN759cOC7LvI=;
	b=pbM3iQa5mN3d026fyrxw9ltBPzK1AEkIuMmhAER7LzXSPtcgeY7VzW2lRwvIr0wSNje4
	 BjfIuaeQk4MZbjg+SxWJCi52O+Aks68+fPJZx5CZE6mrgcoPUrfMEDsleIcdgdsqIkFnk
	 R9rg/vtPRCoxbVIrtIwmouMhCp0TaRGTGnj23tJt82yOfwLP+uPsAbJbaXFJ3nyyg7L/g
	 flf+dOMhu55/CLpsOwqdNsNd43pfU2hTVAbpc38aRiQI/wrdkQKRB0XV+65HbDil86i3E
	 Wwp4HTLxZVP+pn/TTGYO/PbSZ1Y7vRTIBJBCW8IDteM/mj0aqnVz7j+tf/UPwnI1wyA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796274232;
	bh=He9FCgyTsrNEAg5Oz6uUWAvG02MUkluxN759cOC7LvI=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I9dPxuz2EKqg3hIKSxTsBVkCc2UwuKUyHFZHInmcau8/V+LTrjNosls3yMMzZ8Y25
	 aRlV8TcsfsqUCI8U8AwcZiuyBfhO1GehY6VSMM9jscFRFH4fSFmcGIw6Lz+4dZ+ape
	 uyVGqIIyMCGlXLQi/tCzLNCarOvZZMEMLNsCgN5WPlHmGkXIPr2CMm5jEMGr335pq9
	 N0oJHDLGPHIUoipmsCwhvB5e2SOGRrar3fQtRsb1g5i2HMV8RblnkN7JypHidBPO2f
	 VPQ+0t72HZ15CtcvapX70rHg1yK9LszIPHBBHcz5qTw9CRweL1xHhXK8MpuqdDosHb
	 KBl/E3YLYDN9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A12EA859B9;
	Thu,  3 Dec 2026 05:03:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AD69109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1C2C26F8DF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ufi1H0pRbOyu for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 02:22:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6AE2C6F8D5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1245"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1245; helo=mail-dl1-x1245.google.com;
 envelope-from=3t9iqawgkbpy37ebc4ic6ee6b4.2eck-1eejb8iji.k-1eej-fhe942j.eh6@flex--dholmesm.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=MiHgK/Oi
Received: from mail-dl1-x1245.google.com (mail-dl1-x1245.google.com
 [IPv6:2607:f8b0:4864:20::1245])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6AE2C6F8D5
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:08 +0000 (UTC)
Received: by mail-dl1-x1245.google.com with SMTP id
 a92af1059eb24-1b59dfe467eso3996937c88.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 18:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796264528; x=1796869328;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=He9FCgyTsrNEAg5Oz6uUWAvG02MUkluxN759cOC7LvI=;
 b=MiHgK/OiWFFKPKog6SsnSfZIKAXfj+CWeuFvdE5XYj55l+vo8nqcQflUb940Xu46ql
 kMa9HSyZ94hfHetFaAgIUPm7VublKZjwdhVqHe3vrYD0TuuX5KNy0rGQRriJn2p38+Mr
 DYtbf+3+3Zy4FSrrc1dh/HVcQQkNFHJ7HHb4k0v7i4Z0D0OrzGIMszTfG8ihfKYbgGie
 j2DlKg4uQTX4qEw0VIA2gsy41Ir9DIN/tNAbCVpwB1t7pvKzZaImPzsreOVPalNzEHj5
 HtFjjUnUyf+tTCEcQ59ynMZ4qXRwk/IEF4Pp4PAb3y8Ljlq6IDh5lYAR4YNfi4AoMkDr
 +Iqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796264528; x=1796869328;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=He9FCgyTsrNEAg5Oz6uUWAvG02MUkluxN759cOC7LvI=;
 b=KXhjaMT84VzcGMF464oXc3JJxdwUDtyeViES+4NQsPh9ce3g5rK7scUAOQq57krpID
 T7X1qGrW84HYWbsCdnn8c/iYWRRcXV/v9oUtj3NFoM9iPmcVZp3MW6pXZMqBnGKmZReH
 SWJtTxW4kG0FLfzObVyxC/nMEjkCWdx5B21866GrA7LWALyriN/m2pq2Pf7EgxWR09tC
 FcgY1BYBKvoqZVus2LRYuta3B19jzFe4nknU9yrHUEhfpervNlOz8jvc6j+lv6EVGNju
 nCvdZHTHZQvSLElBKetaV2v9nz5zro7LuPPH696rC6h/7bSF5UaSlM8ZcCO7Trq0ZyJs
 dXJg==
X-Gm-Message-State: APuU4Z9Lt05AOQnPxr9Bbr2Ui55Wu355HB1/kmoAeqDpj8Ph4AeBjif5
 GPcwl3ubClLUoUFduTna1qqsrwj8pzfOOfmM+Rs1EytpOHunK/XMRA/UKnVDKTt0NmqiYR2d5tR
 ntTo0sf/a5DdZQVVRGfit4rDOjob95LLmH8iodCeJWbcrJTNMz/vv9ZOSYgzKehz6a783fD1LV7
 PiUlvV59jYD1Rj+ymN+jLOpsXpXNSZl7q6oLN2mgVbqJfSenoBUXxEl1e1Mw4=
X-Received: from dlak11.prod.google.com ([2002:a05:701b:290b:b0:1b5:a9b3:6bcc])
 (user=dholmesm job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id
 a92af1059eb24-1b5568a32damr40385611c88.20.1796264527625; 
 Wed, 02 Dec 2026 18:22:07 -0800 (PST)
Date: Thu, 03 Dec 2026 02:21:09 GMT
In-Reply-To: <20261203022028.04-00-dholmesm@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203022028.04-00-dholmesm@google.com>
Message-ID: <20261203022028.04-01-dholmesm@google.com>
Subject: [PATCH 1/4] qfw/acpi: Do not free non-heap addresses on linker error
From: Dan Holmes-Mitra <dholmesm@google.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Thu, 03 Dec 2026 05:03:38 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a BIOS linker error, write_acpi_tables() previously iterated every
fw_cfg file with a non-zero addr and passed it to free(). When
CONFIG_BLOBLIST_TABLES is enabled all file addresses lie inside the
bloblist, and without it ZONE_FSEG allocations lie in the caller's
table buffer rather than the heap; freeing them corrupts the allocator.
In addition, ctx->rsdp was left pointing at the invalidated RSDP.

Walk only the processed ALLOCATE entries, call free() solely for
ZONE_HIGH heap allocations when CONFIG_BLOBLIST_TABLES is disabled, and
clear ctx->rsdp on error.

Signed-off-by: Dan Holmes-Mitra <dholmesm@google.com>
---
 drivers/misc/qfw_acpi.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/misc/qfw_acpi.c b/drivers/misc/qfw_acpi.c
index afa3b82039..7cb81eb222 100644
--- a/drivers/misc/qfw_acpi.c
+++ b/drivers/misc/qfw_acpi.c
@@ -245,15 +245,23 @@ ulong write_acpi_tables(ulong addr)
 
 out:
 	if (ret) {
-		struct fw_cfg_file_iter iter;
-		for (file = qfw_file_iter_init(dev, &iter);
-		     !qfw_file_iter_end(&iter);
-		     file = qfw_file_iter_next(&iter)) {
-			if (file->addr) {
+		int j;
+
+		for (j = 0; j < i; j++) {
+			entry = table_loader + j;
+			if (le32_to_cpu(entry->command) !=
+			    BIOS_LINKER_LOADER_COMMAND_ALLOCATE)
+				continue;
+			file = qfw_find_file(dev, entry->alloc.file);
+			if (!file || !file->addr)
+				continue;
+			if (!IS_ENABLED(CONFIG_BLOBLIST_TABLES) &&
+			    entry->alloc.zone ==
+			    BIOS_LINKER_LOADER_ALLOC_ZONE_HIGH)
 				free((void *)file->addr);
-				file->addr = 0;
-			}
+			file->addr = 0;
 		}
+		ctx->rsdp = NULL;
 	}
 
 	free(table_loader);
-- 
2.56.1.911.g883d8bcb20-goog

