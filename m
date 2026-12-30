Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A851606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0i/vH3xL;
	dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FEcr1Id4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 15F96405B9;
	Wed, 30 Dec 2026 18:53:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id obV-7EWjOaFP; Wed, 30 Dec 2026 18:53:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4DAEC40595
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798656816;
	b=j2+POV6j136a+pZOyLqVAUvClIFs5sJcSSKJywvyA8bAT+XvNN8xGgVgQhjOhFgxDD2O
	 PcIcBTdjzoCP2lZeJIBe0aL5kFYI/3cySXzsCqkmkIjh4auGRs8V2f0c/axo4e5Mwkrie
	 TDsaW/54BSdKYGUyvU1uQNuzdplxFgzzxr+Mlu5k0pgoYVmxGRQFfH7DKK6q9kZ45ypNz
	 mC2I7kJ59CNPS4ZVgvbFPQOQkizoWy96nbFqKtGcV4N2PMkGnYaff8owUHOZRykj4CuIb
	 EM3wM/TyVhSAy4n1DGsDWwEg8c6+/c/gZ/LR+hKUYT8/mj5JBVSmraOBm35+kEPqpAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798656816;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Db0ZrMxcsTUhy8wE+jLERt4JHILscgMuDErLdV4JFME=;
	b=UNvE+fkYoJTyF8nBndkZtxyBOWAvFFQN4ekw7BEljINoCmDYCJf80xQZI2EPLueg7MxQ
	 aLVhlGnAuJ3dgpqSHq8059iDIzDc7OKqeJPW8Rg/o8sGHAdWNekdZ6JilnL25we1dEGRx
	 MYxLv66SL+qWfUQZNCzYv7/wDmMNRmCJ5IMGgT4w5X9erWMh7K9qjeElObxKxQYFn1jZo
	 rnOpTQWf4zKXNMzzNK4QfnvZ8b5mHELiJJEzA1/ID8g/3b2XFaaAt3MnCyz6pdcRpvU0t
	 AknAKF7FguJC0iXws2x/V9z8o+qekwD4xBbqI7yZ+rg4yqyDQQ8iZ+FZfXSJ6nKSKOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798656816;
	bh=Db0ZrMxcsTUhy8wE+jLERt4JHILscgMuDErLdV4JFME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0i/vH3xLKRcAG2OZo74apDV2U3jKq7t6vKI/1ex8QWB/PzSIQCI06jRmu5WWe7nae
	 A4FIH0G+6ltTJk2govUoi+NWKBWBGxMJZ+XgNc4vFe6nF0PjfgQ6QCzwyXc2t5wq2O
	 16WCxFxjd87NoBN8aYpQVfrIUxPJidQuzm/YwZST38Eic3XpSbNXE2PB5nokptft5t
	 yC1TRtCNSxWUtY/63J9GU24X7ZKqXruxlQWcePMUgiHAQv2ZEJOvsxAGPDkRZL6hwZ
	 Kn3gATKBDw0KdLwAeHsEPWdCYXKpc8bJfqmmXoBseM6ZDywn5MCo4TpVNonuE9AJKZ
	 AuS+KyQ0cEgqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4DAEC40595;
	Wed, 30 Dec 2026 18:53:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A047BD3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 419D7606E8
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wU7lHzSpIHAz for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 18:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 99689606D7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=FEcr1Id4
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [IPv6:2607:f8b0:4864:20::132c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 99689606D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:30 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-386bd881d39so12267181eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798656810; x=1799261610;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Db0ZrMxcsTUhy8wE+jLERt4JHILscgMuDErLdV4JFME=;
 b=FEcr1Id4nPXFNCj+zhZ2xqMYvY637tQliT02iz5xmAwZEpUYbpbRAl3yeBvpvi5YNd
 Nttfe1BM4KgWX2rw3EGikFilqE/qEAzDVZ5/jPULTdTwmsR00RKqgjwvXU0WtWMbrrBn
 FF72jl9ZzTte8c2WDIWdr/0fLlw2G73MeK01HWc7aVcaqaDRLpNAgqdFmgJlCrSTtRDV
 mYwbrheUsfUKPpQcTQkkXijFI3YXBLOZWJS0p8lbA1l5ybDrtC/OSAuQcfs5FiaLAaXo
 kvdp7E247ZQ/L3Iz+RvKK5ecEUAgj6rAXvurcEzAfXDIG/NINN7vK+eHQwaCOA5yeVSR
 npcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798656810; x=1799261610;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Db0ZrMxcsTUhy8wE+jLERt4JHILscgMuDErLdV4JFME=;
 b=Wv/WIW3jqMCWelnaUopqTz5CBJ3ATjQarpFMcMUbVPheGt5TRHx1zrsRYUitp8L+G+
 gIwsfOix5KPLRBN/8a3YQeOFPjJqIzLYoUcOr+9+XnDVR91ij2pYL4fxrPy6Agr/XnSx
 j/qg7BCc9Uoso/dcWf59n2G5mQcJtPQ5wnpPByN9qSu2HAo+3ZIx0P69Rral0Wwjm/bA
 jfd88vpGuW+rsBykGOqfYn++zaJ9IE/eImIE1Pn6BddLHpLvxmb9+p0Ftejc8wn7GQAa
 MuleVbjc1MX7kYEtkHctn6vBNJp7iBEYl+IcoaJWCtlGZjudUQs/otuJBoXPGvcnzLPg
 7/mA==
X-Gm-Message-State: AB4q+uHH54KD/lfzr0C7zIyaEPotefT8EibuR4StLlbtgb7gUvCcN17A
 XVERGXnmwxK6kVOqv8UpmGISHuqjh4osrFJ+J1gZv7zL8I/eXelM+ttul8gYHWyR2178+a1MT81
 KVJro
X-Gm-Gg: AZFdTZfPYYvrA7O2OMVkcwV5BllRY0mwKt9kfl5/HYNTn5URrXpYk202I+1WR0R+RIy
 GVhRqpA7+nZln/jCtRrVbmnwQpFK098Wi4ML28a2ihEmdZdbndv7PF8Fysg7IrYhXknFHv1aMYN
 GK97pAXk8s8khdYK4/iGjmgniUEwsAchPsPzFfF8c+OT5qxDwyJgzj/cfAEDyREV7OZJ1Gakd9K
 vtnetOLhh7qjX7g47lz9sJpeLEHG4a91G8bnTA5IbnFRB9y2EV3NQEWNZ6hfrnpk7k0a3NLpwnB
 hwlj0raiUWfO9f4Onk5W7RalH7C7O6+msBGXltgKKGU8o2ll3SbWZpVgdyMCJo8EzZ8371w+ZYh
 HdgIVkBGoBrx7ofCnBh6En6Dm6gMWrclKDRPFkjYH4Q4qo0Q65U1wlaiRUMLGmFoEZyHNZF7RQX
 yhOu6jA3heaVMHbdWKuBVDrXdZa/hG3U6atoO0jSxmsjlILJfFxbOOb3Upx/87+PZYSMj5AhQVf
 NbFSKDaG/30dngM2LvL7DYEMeSmqpFjO6700ao+dhQe9jRs6snXgU2HhYF+niTCtPbaq81vTOvk
 piEKZrd2E8JfWPZ5T7hhsqLPNHwzLucSxF6X/GGFOgEy6y+ZaeOsEmq5qxFpwYVJBLWkrCqGwnh
 yxY+uEWQl+ah45LlgUA==
X-Received: by 2002:a05:7300:a947:b0:387:4d80:eebf with SMTP id
 5a478bee46e88-38b2785aaaamr44820151eec.5.1798656809967; 
 Wed, 30 Dec 2026 10:53:29 -0800 (PST)
Received: from desktop.. ([2804:7f0:6403:d0b7:dc17:2dff:6977:3545])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a393391sm129126950eec.24.2026.12.30.10.53.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:53:29 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: u-boot@lists.u-boot-project.org
Cc: Sergio Prado <sergio.prado@e-labworks.com>, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rasmus Villemoes <ravi@prevas.dk>, Neha Malcom Francis <n-francis@ti.com>
Subject: [PATCH v7 3/5] binman: ti_secure: drop the redundant keyfile re-read
Date: Wed, 30 Dec 2026 15:52:47 -0300
Message-Id: <20261230185249.4128251-4-sergio.prado@e-labworks.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230185249.4128251-1-sergio.prado@e-labworks.com>
References: <20261230185249.4128251-1-sergio.prado@e-labworks.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Entry_ti_secure and Entry_ti_secure_rom both call super().ReadNode() and
then read the 'keyfile' entry argument a second time, with exactly the
call that Entry_x509_cert.ReadNode() has already made. The second read is
pure duplication, and it means anything the parent does to
self.key_fname is silently discarded.

Drop it, so that the subclasses use the value their parent decided on,
and drop the EntryArg import which becomes unused.

No functional change.

Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Reviewed-by: Simon Glass <sjg@chromium.org>
---
 tools/binman/etype/ti_secure.py     | 3 ---
 tools/binman/etype/ti_secure_rom.py | 3 ---
 2 files changed, 6 deletions(-)

diff --git a/tools/binman/etype/ti_secure.py b/tools/binman/etype/ti_secure.py
index 9573fab088f2..f0552ac033b1 100644
--- a/tools/binman/etype/ti_secure.py
+++ b/tools/binman/etype/ti_secure.py
@@ -5,7 +5,6 @@
 
 # Support for generation of TI secured binary blobs
 
-from binman.entry import EntryArg
 from binman.etype.x509_cert import Entry_x509_cert
 from dataclasses import dataclass
 
@@ -137,8 +136,6 @@ class Entry_ti_secure(Entry_x509_cert):
 
     def ReadNode(self):
         super().ReadNode()
-        self.key_fname = self.GetEntryArgsOrProps([
-            EntryArg('keyfile', str)], required=True)[0]
         auth_in_place = fdt_util.GetInt(self._node, 'auth-in-place')
         if auth_in_place:
             self.firewall_cert_data['auth_in_place'] = auth_in_place
diff --git a/tools/binman/etype/ti_secure_rom.py b/tools/binman/etype/ti_secure_rom.py
index 7e90c6559409..f1bc9e7577e6 100644
--- a/tools/binman/etype/ti_secure_rom.py
+++ b/tools/binman/etype/ti_secure_rom.py
@@ -5,7 +5,6 @@
 
 # Support for generation of TI secured bootloaders booted by ROM
 
-from binman.entry import EntryArg
 from binman.etype.x509_cert import Entry_x509_cert
 
 import hashlib
@@ -71,8 +70,6 @@ class Entry_ti_secure_rom(Entry_x509_cert):
         self.sha = fdt_util.GetInt(self._node, 'sha', 512)
         self.core = fdt_util.GetString(self._node, 'core', 'secure')
         self.bootcore_opts = fdt_util.GetInt(self._node, 'core-opts')
-        self.key_fname = self.GetEntryArgsOrProps([
-            EntryArg('keyfile', str)], required=True)[0]
         if self.combined:
             self.sysfw_inner_cert = fdt_util.GetBool(self._node, 'sysfw-inner-cert', False)
             self.load_addr_sysfw = fdt_util.GetInt(self._node, 'load-sysfw', 0x00000000)
-- 
2.34.1

