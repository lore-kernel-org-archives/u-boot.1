Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EA7606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LaBpNJ1s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LllE1895
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 692CD82264;
	Thu, 17 Dec 2026 13:33:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sjo4uS-QJLEN; Thu, 17 Dec 2026 13:33:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CF13C82265
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514381;
	b=HfHYfIHWqtIVo8saPxyEcvIQN3h17VA8UoOPlSOOS5t+zZOqp12D55Qr7tA4noMZM4nm
	 tMm0l4rSHzgtpl7ZVylV3VuUK8Cx5RYx0YBNN5AONmdoxBOYbfzew2pXB5DGL6qwQ8SjI
	 3cElUldygz8VXp7bu4nGvMlR78BnSiNIMuvBXRvHBXis0cm++2BR+oSpSMY60O1V7tNhK
	 Cx0fj//w8wuA/tiGb4Xi1s1kc5IwvMDoBv0J4xio7b7+yZLPAmQ5/SazL611wfJDouPhp
	 yAgBCHdmyrZIX6o+5X3kuoyl94ASxzKIuONnMR4M6rVGtKBiU8fYjWWvKaxZItZvZyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514381;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4aDPDOQpHb8m2DWyI58Sf1XmCduCfzjUdW5cwidDTyo=;
	b=SqqDu1h9RxxRfasmwvjdZAsNkHS6IXXMt6CGwpUMSBL/egCzzScSnDDFojRcE0IyLyiP
	 KiQMy7VWWIXY6m4RReJluzn/BkP48kBjp2QAytz7mQ25SUB5FgyNQVNo3kQ9bL8+kAFGp
	 aEcdIaL9BS2sh0APn8YR8IrXLQP/3TFqJ8DqH2j63ju8Fz6/CPZor/bcb+vryrY/XXAkO
	 e2pumL0XECQ+DgtlLVzr7ZHUvbrNxg7D4AAbZ4whgp+WQkkDnYqfQoxEM0fqrUj0vq93O
	 4PU0AU1d9SizQQML3jfR4fUA6jCdeed3A9spYINB96zkwbrHbR7nUcu4XOuOYSuhE5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514380;
	bh=4aDPDOQpHb8m2DWyI58Sf1XmCduCfzjUdW5cwidDTyo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LaBpNJ1s0gHz3G8g9b3CbStzfhU46QY4IcZWniuAK6EL/qYNwSenk9kzE6YKifMFZ
	 TP6Yd6KNiCCHg9BsBvSjwHSs/5/tYjxJNBRiiViSBrq9nIiKmsyDLPqn8a0B2V4Wyw
	 l+P74IBMbkjlg6K7/mTqKxHcAU/GAoEeBittLOwX6U58klKIGJ5J17LieuyHfXa+xW
	 jG3mArZ9dAmnrjaaHFlTtETIXTTXOmCJX4Aja4Wu9Cy+V9EzQWfYQhJnNS6sSQhxc6
	 q33A3mwixg5D38I6pYWqjXjhpbUbhSKqGLL9y8B7PaOvxHwJNwGoVPZ6VIQPGSIhbs
	 hQLt7Zazi6qWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF13C82265;
	Thu, 17 Dec 2026 13:33:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AAD0D7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:28:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1CB7560665
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lxlnnW3mGZDU for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:28:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 71C4B60650
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=rw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=LllE1895
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 71C4B60650
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:28:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95C8C4017F;
 Thu, 17 Dec 2026 08:28:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2571F00936;
 Thu, 17 Dec 2026 08:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496130;
 bh=4aDPDOQpHb8m2DWyI58Sf1XmCduCfzjUdW5cwidDTyo=;
 h=From:To:Cc:Subject:Date;
 b=LllE1895qYufDemqP02Z5nwlnSVDhUQfaYhMzbeECFLv4GaCRqDIBlBHDxRSuIppk
 tIQ7FH/H2n0xBsf5Y655P/kGfOhgi7HaD20gY81xhbL4418++UL8hnzcICUvXrKiFW
 r921S/pCbj7QZ+wj3NxowmxeS3VEqcL9rYyK8k7QelFBflBmO4TPagoIJUScIpBbEt
 v88/NGeL4CtfAjneTUX/wekZxB0ttEmwA7zfAWXUIT1aZURvj4r6+sZ9cu4uGgKmer
 V2CutqCbnz7iqtFzXF9H5fzyKJOiSYedLU8837d8Jj3Ui/v00+rdEoh9AFdVEX/uyC
 RosCwt6BBpfmQ==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, alpernebiyasak@gmail.com, sjg@chromium.org,
 upstream+u-boot@sigma-star.at, Richard Weinberger <richard@nod.at>
Subject: [PATCH] binman: Allow RSA 3072 keys for pre-load signing
Date: Thu, 17 Dec 2026 09:28:34 +0100
Message-ID: <20261217082834.263019-1-rw@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Weinberger <richard@nod.at>

There is no reason to not allow it.
So, let's add it to the allow list.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 tools/binman/etype/pre_load.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/binman/etype/pre_load.py b/tools/binman/etype/pre_load.py
index 0d953cb258e..656e5519c02 100644
--- a/tools/binman/etype/pre_load.py
+++ b/tools/binman/etype/pre_load.py
@@ -24,6 +24,7 @@ PRE_LOAD_MAGIC = b'UBSH'
 RSAS = {
     'rsa1024': 1024 / 8,
     'rsa2048': 2048 / 8,
+    'rsa3072': 3072 / 8,
     'rsa4096': 4096 / 8
 }
 
-- 
2.55.0

