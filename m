Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC86A606A68E
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZVI/nFi/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEEXLBKX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B58F4607A0;
	Tue, 15 Dec 2026 00:45:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hvSQMMSk_BAJ; Tue, 15 Dec 2026 00:45:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0980E608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295524;
	b=CZ7+KHXgWxtD7D9ZEIAx5whfmJow83m+gJiTQ4RzrFK/RAzNC4FRVG0UhvNOPAP/7v9V
	 k50JrHqkrfM3hIRk3tw2oeuc6QvTrZBUibcdjBmxX5aueJXGLXnBT3a0Z1umGGJCFh8OK
	 ZohuZ3V5TiY8xBJIiXfLYo/yRP9oaadWV6L5uL5genBs2izFU/PYuvSq7+k+4Nj2drB7H
	 qJovDjryfJe2YUO730x1/0p92GZtMJz5+KrXnxhJ9hN6MuFePrWaEp16wejSZGoPw3iqy
	 Of7o+J5mt0+BG5Cw6jT/jBc9KIeeuRUbJnvb0fdTAOyMAGaVmQAOdZlF3THmsdRivbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=3NmxpgT91pBV2ebDLMFAoEfc4Vvd557xifoH/KKHRGw=;
	b=UnpYOSn80Lc1R222KXejrM3uXaKM+qHIGnOj5QN8RxWCiD27v7lk2FClW62nQF7HrkNy
	 aM9kyK8EIfBlXowCh6OciMklOTsmWQMCXBI5BFXEPH+8CTjA7xJBkZ28hgyTWi7VU5Yna
	 eJvoIt7OycsKQpalfxQJnMiCcX1w2Q7zX9KcNj09rTprR8d3r1bbsidvg72bkDx/m2jtv
	 HvhTOUHAvo1H1uXmCKCmqXiITPfoPQqWLSDMYZFaz4/xnXhTPPVlBDumtiK7ST4H8WXwi
	 E7hJwxsm9gAnICO6tCFpnfJ4dUo7gNcfFtwaqODUFnaqzYxKOsM2JyhybaUmdsrDqGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295524;
	bh=3NmxpgT91pBV2ebDLMFAoEfc4Vvd557xifoH/KKHRGw=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=ZVI/nFi/0eMcV6di9BM6I5CjV6J2kcjLRhQkO9GMk1UZc13zh9GAs5W+t5jjQLcT6
	 MenXJE/DhFeQwYn5IPAQkovhCYUnYvpAfg/VFyxi3AYF/jvwU3qjhx8Kf+U9L+YWmd
	 NrLuw6eQBLX8VnZwBAp/il1G5I3aJfejd9NopS1r0bfykKsQsmXiqfXN3ZzuxEbrKW
	 80FO36aoqSvMqnOL9/etBVGBmd82UkQh+Am5THdvONkjn9XIPnrVsQlEq6xovYM/+6
	 LpT+GrgsgzG5S4ChB1tI9kduThMOTp7DtS+bUZ8o7+u1noOoe1ScDvJx5MXe1zz9Rb
	 Y0OT0dPptFToQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0980E608E0;
	Tue, 15 Dec 2026 00:45:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 22CDE13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:03:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1933E80D5B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:03:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TGX7jHifI8i9 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 00:03:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2849380BE8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=bEEXLBKX
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2849380BE8
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:03:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A8CE060120;
 Tue, 15 Dec 2026 00:03:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C22A91F01564;
 Tue, 15 Dec 2026 00:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797293012;
 bh=3NmxpgT91pBV2ebDLMFAoEfc4Vvd557xifoH/KKHRGw=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=bEEXLBKXI2sc164hsU4uLaKfkY1PpZT8mxwWHH4CoNssTj7iG+M0Avio5k3koKANP
 7G38QEVP1kVHa2SPOZHC6NqdD1ZaI3WudiWsXj6SpFAbZv5Vwlbaj7m1sgxsHIK18c
 +J/YWFZ8PokOxsxbFcqvzXrghFO/3GmEVRm2FIuyUvWsgR5/AfW76j9IaBjR1T3e8J
 /7zUGtdx0StkBBmKo49doHRn5Pec9E6rK7VNoTI+QuBy1ecBFCkKcZMz6iF09xmiz0
 RsH4coMDsBfb4+9l41JPrmxfT6i0dkNaC16JeJKlTi8hUNTd6YzmsMLCWSOy7epwcL
 2RHyUUtpA2lzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 25F124D10A;
 Tue, 15 Dec 2026 00:03:31 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 01:03:24 +0100
Subject: [PATCH] boot: pxe_utils: fail when the append line is truncated
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-pxe-append-size-v1-1-82a2df1fa5ac@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJLQ1Br2JcQPsDw6I2HTUEw
 t2puvwW7+2kyAKlW7VTxkdUnrHAXCrycx8nsIRisrVtjTWOB8dpBfcpIQZW2cDXbmwb3zkfXEM
 lTBmjrL/p/fG3vocF/vU90XGcGFxcAXYAAAA=
X-Change-ID: 20261214-b4-pxe-append-size-98f63c84cd43
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, Petr Pavlata <petr@acrux.cz>, 
 David Heidelberg <david@ixit.cz>, Alexey Charkov <alchark@flipper.net>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797293010; l=1896;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=HnRpbI90Tn/pmoUaD43PW4gzMZ4oj/qJ9DdI3gKOpbI=;
 b=5Vd7ByN2yf1yGNatBV4Iq6GC4Xnwa5lWyov6EDonNSUlH6MR5Q3ppsZshIAvjnzTduyQyO/J6
 r/C0TjkVfKjD5yo/0HSW/G09rwhOTIZYWMT5l61C7fWCp3aAvGhYMLV
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 00:45:17 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

cli_simple_process_macros() reports -ENOSPC when the expansion does not fit
the buffer.

Check the result and refuse to boot the label instead.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
label_boot() and label_localboot() ignore the -ENOSPC from
cli_simple_process_macros(). Therefore an append line which is too long
once its variables are expanded is booted truncated.

Check the result and refuse to boot the label instead.
---
 boot/pxe_utils.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/boot/pxe_utils.c b/boot/pxe_utils.c
index 8ec48a43bfa..10c1f273f55 100644
--- a/boot/pxe_utils.c
+++ b/boot/pxe_utils.c
@@ -283,8 +283,12 @@ static int label_localboot(struct pxe_label *label)
 	if (label->append) {
 		char bootargs[CONFIG_SYS_CBSIZE];
 
-		cli_simple_process_macros(label->append, bootargs,
-					  sizeof(bootargs));
+		if (cli_simple_process_macros(label->append, bootargs,
+					      sizeof(bootargs))) {
+			printf("append overflow, expanded to more than %zd\n",
+			       sizeof(bootargs));
+			return -ENOSPC;
+		}
 		env_set("bootargs", bootargs);
 	}
 
@@ -632,8 +636,12 @@ int label_boot(struct pxe_context *ctx, struct pxe_label *label)
 		strcat(bootargs, ip_str);
 		strcat(bootargs, mac_str);
 
-		cli_simple_process_macros(bootargs, finalbootargs,
-					  sizeof(finalbootargs));
+		if (cli_simple_process_macros(bootargs, finalbootargs,
+					      sizeof(finalbootargs))) {
+			printf("bootarg overflow, expanded to more than %zd\n",
+			       sizeof(finalbootargs));
+			goto cleanup;
+		}
 		env_set("bootargs", finalbootargs);
 		printf("append: %s\n", finalbootargs);
 	}

---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261214-b4-pxe-append-size-98f63c84cd43

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>


