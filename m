Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283D8606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 07:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g+quirS6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kd+aS+aC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 041C760688;
	Sun, 13 Dec 2026 07:35:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HE-ppK_4QvIk; Sun, 13 Dec 2026 07:35:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 42654606CC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797147335;
	b=V3t9UOEPdrJsYcCSoU0lkKK3IU6cEpKN1U41mnfB2SCSH3d65rQwjZNGk0IV0tNMmViB
	 jEWBhg5L/HNNf+q2E+v0fjFtlm3/8YhXbrVLj3QDWHEJWsBezpUqYHtMZrZVTUdhEHkZx
	 uR6E/HJ7J8xhK5cyUvwWN3bvIXSpHr0zGJxUeISxE6fnCdfMBzhheTOvmdcbCNQflekAV
	 P7otlpZPiprGIdq+uUjtqVLaoRYC9eNfJMPfiF7TEN/cwDPX+rQMm7wcZzACqzIVbdM2u
	 99MVmxOKnR9qUPf9Y4CDl/klzB8hiNHy3sstEJbYEP1DQpKy0bOlcy8dR9AotX6YbsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797147335;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ShLxuvCZ4MTXIORetXg3PJnoyZmeycFGKEILxr/Vofc=;
	b=LxsxpAPgu2bEm8wQkkgLL7Q5HRnM5MDQa01oU0GHTyG8XyUHxmpiU1IIA1KeBtY4sVZA
	 goFJl2WpyMLG1pq1uOFoUSUZpo8aIC/nvQq8bT/m4snc3SeKe7hvqo+jYnmHCRu6y6zLR
	 zX4hOLvCPMbjik3T9dtN7zTRr++T405W42M3r+z7lYMkuwvlnOjpxsfmVC9HOf72en+Jm
	 Ql2vYjp25Erfyy9vwpikwC0coQZ5iAZnFBSm3S/XHOdM7lITqY8woBSF28KC0xYBOWQKL
	 u1qpG5IjQIlKqXNn2/NvqKysohX5R6a7rI73yf73RrP1YgE4rHrmuDZv1ihn5hyzo2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797147335;
	bh=ShLxuvCZ4MTXIORetXg3PJnoyZmeycFGKEILxr/Vofc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g+quirS6lxKcvuuFjv4b8Th1fHCt10OZEP7rQdVVBSE49U+xhDJteAiAQ2B34fHyN
	 +Nj+gvSrl4XSDP+FS98Y0TMImKFRjJgyQXw7De9SfQ0ilmC4iVk2Ks4kzglKajSnKa
	 xR0UVL+/hvlODR3xdhqaoB1mFfSKAoTJy+CsLS6/wHMF5Jwka975Mwom/73oEvVW/F
	 iw3dtOiKnuCYJ7hMYnEvQl0usEzrdQehaSh7x6oYKi1IoFqW3FZjhYsw5rmM2PHgd7
	 2mspGaZt9dKhfOyQHPS/mI70kWhQA7z24PObBHzMk1SJPwhdO04JCOGh1pl00jWq9T
	 H74Lliz9GJamw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 42654606CC;
	Sun, 13 Dec 2026 07:35:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08B65364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE92C80F55
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hC_enEmb7WCw for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 07:35:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EDF3A80F50
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=prasanth.padarthi10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kd+aS+aC
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EDF3A80F50
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:32 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 30FBE82FC7; Sun, 13 Dec 2026 08:35:30 +0100 (CET)
Received: from mail-dy1-x1333.google.com (mail-dy1-x1333.google.com
 [IPv6:2607:f8b0:4864:20::1333])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id EE9BF82FC7
 for <u-boot@lists.denx.de>; Sun, 13 Dec 2026 08:35:22 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=prasanth.padarthi10@gmail.com
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38431138772so3187416eec.1
 for <u-boot@lists.denx.de>; Sat, 12 Dec 2026 23:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797147321; x=1797752121; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ShLxuvCZ4MTXIORetXg3PJnoyZmeycFGKEILxr/Vofc=;
 b=kd+aS+aC0xt8GIeRhPv4yvXaMmF0BLJrjRSMcHdLCGO7JM36NiUgDeEH5Y56q/LkMO
 U/v+KMcoHAAX6F7qYo9jvVJR7yFHD/MsJKl0oAP7yaXUXsOBilhZUq+ni7RCwk4qm7ms
 ZDcZgv2u7UfXYhbUMnouRRCM9bJoLua9CYFLGPu7IbHBxnX2tDjzmdPppvwdUl0eFXqn
 S4ot5xYPyNt81vElKsDylVS9iWIdlceA4IEycf3v7bOH17Ml/L2VsTHzyg+LjGFdZV27
 FLxXHaktEr5z83bWmP2AlbyKmcZhI9iPZ3lw+oE/ZV7s7D36hMZzsuMAlgI3+MN84XML
 AXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797147321; x=1797752121;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ShLxuvCZ4MTXIORetXg3PJnoyZmeycFGKEILxr/Vofc=;
 b=H2iXpWXzA+Ai7dsr51xe+ai93X+dfzStV8vEUt2P9CNX/0thaqfxyUtjJQiAy/uT4o
 Cb1j7cQ4Y1vK1qQioOgaCnvLeTIgw1hWJ4rH4NgQxOAlR+s75jL+w3uHmjj/6GCdQ+EX
 xliCQU2eDDFJ7yQ7NMWZgYK6vZ74cDwFxReOy3jFGebODo71zQF/Lv0ccq7usKVFjJzn
 k3AnYK+b2NJ7XzRMpodGFGNbxd19ZqbKGd4dG0FVjENinuLpl13EdIeXKQeskvoeaU4G
 hwy0Vu9/El230hmwmy+UlAogEOLmYix6ZBJAE4Bgth0mCBmcyT5Qwg5IkCJBfG9DorxK
 YN8Q==
X-Gm-Message-State: AB4q+uHtAIyy6MO4lOOD1CoKAM7EOj37oiMPVNyu2uyxsnidAZoQxWii
 S22yEGbKMZonde75d+Tm521KqwUPBjxvqePt1HAYb4ltoTnuCKIMrggV2ScZ9A==
X-Gm-Gg: AZFdTZf29afuojfxRCU6srEVfDYwuEIlpG9QOJA0JAsXKduMd5vhpWNZuW9HjB4r5Ip
 j9npLTUbCaU5eZ1gLyaImGrHwQsXC1zs0h0I+wP4AI8ouMBrTrZ1nJ2LjkuYX9lpC4Rc/ZSoDI5
 yvmTAqxU9IiKtI3mHIixSLh3CNRXQ61TJYA1RZT09sSc5B7UO6/VbkpA5l7fxUznALrAyT8XWvf
 Igi/3zpWtJ4eB6iBXrWyH7PQq/4hH3omrG6lRJsA6suKJDd1kRwiYedc5WZllX4Yd1VlKsueaHq
 JQy9G7HoVnmiLfmWI28E49dmAMcaa8L+PNcTV7wnTT0Gu0Rel3Ron56XuTfaKrhID6wY/za2p/i
 +/Wd75LzUOg/QU8/cIJ3h2Loe3sn+Q3YV488r8876Ui18pfLFWDOoxbxPqMnfmtzfzHwaGeJnpd
 ad30kKKdpf7xdOPi8D04ZjXrTOg66KKxN+wPTuAORn+BWuzrCpgeTkIy77MWImT8Rv4bf6AVUvB
 sxM7rN9PLfVporTj2DBj7UV2w4MjTIX66uh7oHOFyzT4vIQUA4NRHtxMhz9StiKKSvhcFbykQ7G
 4IiyyyS9cO2RnuEFm5ub0bTwu1xhM18G0poj3hvvE7xiSj0=
X-Received: by 2002:a05:7301:e22:b0:387:2ecc:c5bc with SMTP id
 5a478bee46e88-389f644e44cmr4768304eec.41.1797147321126; 
 Sat, 12 Dec 2026 23:35:21 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758e914sm18335636eec.4.2026.12.12.23.35.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 23:35:20 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.denx.de
Cc: ryan_chen@aspeedtech.com, chiawei_wang@aspeedtech.com,
 BMC-SW@aspeedtech.com, joel@jms.id.au, trini@konsulko.com,
 sumit.garg@kernel.org, maintainers@aspeedtech.com,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH 3/3] ARM: dts: ast2600: add B650D4U BSRAM allocation
Date: Sun, 13 Dec 2026 13:04:32 +0530
Message-ID: <20261213073432.118642-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213073432.118642-1-prasanth.padarthi10@gmail.com>
References: <20261213073432.118642-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the board-assigned AST2600 BSRAM protection register and payload window.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/dts/ast2600-b650d4u.dts | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm/dts/ast2600-b650d4u.dts b/arch/arm/dts/ast2600-b650d4u.dts
index 8eafdb63..03614ed0 100644
--- a/arch/arm/dts/ast2600-b650d4u.dts
+++ b/arch/arm/dts/ast2600-b650d4u.dts
@@ -13,6 +13,12 @@
 		reg = <0x80000000 0x20000000>;
 	};
 
+	bsram@1e6ef000 {
+		compatible = "aspeed,ast2600-bsram";
+		reg = <0x1e6ef000 0x4>, <0x1e6ef100 0x30>;
+		reg-names = "protection", "payload";
+	};
+
 	chosen {
 		stdout-path = &uart5;
 	};
@@ -128,4 +134,4 @@
 
 &gpio1 {
 	status = "okay";
-};
\ No newline at end of file
+};
-- 
2.47.3

