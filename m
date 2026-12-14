Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845DD606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 05:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nZ/hGuuG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1Pw1d5E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04D3740721;
	Mon, 14 Dec 2026 05:01:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EhJl9K3t0PjZ; Mon, 14 Dec 2026 05:01:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A0A2B40ACF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797224480;
	b=cRKpJhPh3scVcU59q4gnmxtvRmCuMM7yLXsAt/9CD+mjaExYW0Zq8ELzhTXvj7OJ7TJD
	 +drybcmYcDexYvq9W/BewGstZxkLfE6SnjMnFz1kqNmbropuVUJx19dfq0DjPBmnFt/Th
	 XnN17+99SOfor7fPCbl7O7+Tv21UMs0jidXWCocnBQfhExCaIVztfAXHTNqEBPY0fM00J
	 vmmHky6FriUOtElxpqSfCRzY8RVvfcKTdvtJXBYc5ORHBVQ/MM12DAdxDuro2dOxyPagC
	 oY55Z7VFhWJEtAUhGUQVogx5/WeL4O+vFqutfgEQEtpfC5+DXnlNicZSU7xSDHO2B1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224480;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=LtBGr7jgpuGi/RRLJFsCewU1R2JVincG3YAIIxoqbbY=;
	b=IFiFW05q2Jsp2Zxmbk3jde1O7Mi6xAWZf/NdlhM1rQ/u7RwA+NuxHq4ZTj8UR48xEdX+
	 rgfI/rIgo3a4JO6OCqKQudtRjNF9UhMZ9TefsWpc8dTVQ3Etzr5GdIc8g4pUKcbNQS9rF
	 PqvDA3x+NMKzYgcfKZoJRhlbdc7qHwKDXqScbx94JksdlgxOKHZpdsE+4ernIzYWgFGc/
	 ZtUdkkG58GtC9oXko+rPhy5IcfZ6KhXO/AU4PoP5STYp9C8uxpykFqdo3BmtY65Cl1rdS
	 ty/g6AMxr06dfZKIOcG7cKbHlvXWIfO9wht3xQHjp8MpUX27b0quwJzrTlx1SJ+zZ7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797224480;
	bh=LtBGr7jgpuGi/RRLJFsCewU1R2JVincG3YAIIxoqbbY=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=nZ/hGuuG2Iyq37/NoxlMlnZiXQNFWS2pUfl1nnSsmuNUQYriP0CdY9guqUopwwD8K
	 hb7yg/MJ3lCLxR66A2c4M0sD3Eaqiau0qeMX0x22vWtzOv0RP14CBmOZhNq9lnVVCj
	 uQ7b81HoxYH17W8ONhxpIBUGPf0skC1fzBZmfP4/P2G74643uiOEvSdG5FGjs9Ra6y
	 7MvcolG75nZ1E+eOMKpD22Gr66VLKwFz4SGG9GF2jU2cDoxyJ+p1e25Cz0Ch9fqiTg
	 VYlRcrYPQsnlVjnn7297plTVB9zgn4B4M/t68h+QnUMqmoiwxaBV4qiFovmIyHOx80
	 bYAJX5oTdt7vw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0A2B40ACF;
	Mon, 14 Dec 2026 05:01:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B820111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:38:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0CBCF400FD
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:38:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eXmfsnYN-twz for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 04:38:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1777A4007C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+elle.weathered-steel.dev@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=J1Pw1d5E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1777A4007C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:38:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D5F0C60F95;
 Mon, 14 Dec 2026 04:38:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 106211F00936;
 Mon, 14 Dec 2026 04:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797223100;
 bh=LtBGr7jgpuGi/RRLJFsCewU1R2JVincG3YAIIxoqbbY=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=J1Pw1d5EAVvIY2qXI+ChaQ7BYI5ed5va3nmDxeoXw77Df974GJYxYpAFrtQv1D4nW
 9aFN2ulbPK/IYq1DB1fzSJO/pE+4FZq2rL4C89fMLOzfAdSXzYmVsDlkRl9nMyeXd7
 5bMqdIL1huwRe6ad/9t/4w/V9eSD7ouUe1VV/jCnMvM8Gb1KAppyB+fXtfLZblwc3p
 th9JIKhQCmkjbsoFgMePopxCyBeITRU6t5Nrb0D7zAnD5/KYsW57/HmrzIj7yxmiJ4
 9pUqzDO5P60PihUlMbzYXN/K+fjh4iuhV1c/OCw57rFgEswWesFaFYZyAMTCJf84Kv
 d19QzdZu/BWug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 94DB153932;
 Mon, 14 Dec 2026 04:38:19 +0000 (UTC)
From: Elle Rhumsaa via B4 Relay <devnull+elle.weathered-steel.dev@kernel.org>
Date: Mon, 14 Dec 2026 04:38:53 +0000
Subject: [PATCH] rsa: define OPENSSL_ENGINE_STUBS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-openssl-engine-stubs-v1-1-9592484ebf1d@weathered-steel.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJLYLGqxgXbf2BMWYgHTAmh
 Ltbdfkt3tvIkAVGl2qjjJeYTFrgDhWlMegAlnsx+dp3zrsjTzPU7MnQQRRsyxqNTynG9ty6JjS
 BSjpn9PL+ba+3v22ND6Tl+6J9/wAWMcA4eAAAAA==
X-Change-ID: 20261214-openssl-engine-stubs-7cbb58513a3a
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Elle Rhumsaa <elle@weathered-steel.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797223133; l=699;
 i=elle@weathered-steel.dev; s=20261214; h=from:subject:message-id;
 bh=ZjEYpR1ksRxXK54cBDPXobahGRecYNeJVvduxxfBceU=;
 b=H33FNDlLf+01Vz1WyqwwXNneH/XHmyF5iAU7foxVmoj7YuLenF6oCJf9UP7F3d30I0ZrNO6//
 2Zndv5Hb/9rCPPjFypwpxwxAlB2/De9dTuuGBVoHCUIeTGliWCY60hj
X-Developer-Key: i=elle@weathered-steel.dev; a=ed25519;
 pk=IJKRHL0s2oFGD0zRkhBfjbnumqF801gpfYG0vlkxGOc=
X-Endpoint-Received: by B4 Relay for elle@weathered-steel.dev/20261214 with
 auth_id=1870
X-Original-From: Elle Rhumsaa <elle@weathered-steel.dev>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 05:01:16 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: elle@weathered-steel.dev
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Elle Rhumsaa <elle@weathered-steel.dev>

Defines the `OPENSSL_ENGINE_STUBS` macro to provide stubs for the
deprecated OpenSSL Engine APIs.

Signed-off-by: Elle Rhumsaa <elle@weathered-steel.dev>
---
 lib/rsa/rsa-sign.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
index 0e38c9e802f..a17b82765c2 100644
--- a/lib/rsa/rsa-sign.c
+++ b/lib/rsa/rsa-sign.c
@@ -4,6 +4,7 @@
  */
 
 #define OPENSSL_API_COMPAT 0x10101000L
+#define OPENSSL_ENGINE_STUBS 1
 
 #include "mkimage.h"
 #include <stdlib.h>

---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20261214-openssl-engine-stubs-7cbb58513a3a

Best regards,
--  
Elle Rhumsaa <elle@weathered-steel.dev>


