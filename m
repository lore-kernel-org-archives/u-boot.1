Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFD5606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ESE57Z93;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnVnXgb9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2AF40822E9;
	Thu, 17 Dec 2026 13:33:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9NVCCDUbFBTU; Thu, 17 Dec 2026 13:33:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 702A482278
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514427;
	b=ffy2+bGhVuGsvYsMfH3N30KdjtrPfeQzazo8tpy2HoZLo0ML1gn9n2BiUCdHts39C+p+
	 U+MXVt49TscdBlmb+mBSMKqBNHlRlfebJxItDcuW8b7/fp7CHNUKwS9+bFrX42m4r3EXs
	 1XvFWMTgeQYeEQhv/hPZwaeQNWAvplfHviKaBN21KV3fH8haMSWR0JSuv90oZUj4hCHOu
	 nqZTRO+J6KaU0gLXoxNJkwDiCA59qh/9TPYL0XreJlpNgSrYVs2R281X74kvBNIKwsdMC
	 k6kSaXoPBfe5pnh1TbCMgUjbm3EZ9UMv4vnXQc/2SAdCf6U5bVlDhHaPh+eiVjJKctA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=XxhgTVjbarK/AUfbh0vJ94awh4tPalyYw5s8Uqd6NSU=;
	b=mof1TeagRfOGriliRowoNgJpv8orxOXvoHRpxZDRvvGXhk4H4a6r/uZ9la3oOhmoGJ6g
	 SqGT9HUr07SYzmgwR9dSFYdGzLzXqClOBPNmQm6g/KpAtNyaKUbil+HhkmqpbVHWC1gNc
	 Ylo/d4fN+U5msdf4cRbjnzfPvzAIGXHkaG3IcHQwI+BljwUwmk066wS/SSY4J1Q4fS+O8
	 bcSMy8aePH3KHReszkZw42HIJKprNTZUNAqxdXWSgf7RJAWoIc0v48Rs8F3t90tB2m9u9
	 YG55zDTNEhhLwx37cg4iOKv/XieDrJe5e0asZ9SqRqhH4l1QJmjxjBWhRfkDT5I5yrw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514427;
	bh=XxhgTVjbarK/AUfbh0vJ94awh4tPalyYw5s8Uqd6NSU=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=ESE57Z93z2+nOE3mlJFCh4fHCwi4B0HKS+OvlWZPyENNTgRYQ7GJ88vDxLdofVTVq
	 LFv5Jjl8Gf6xBBAZ0B/udyg6qT0lvgJkujkRn45+xZrE9S74gCTaPAcaYFx1KV4q42
	 38SRF4q7RqPOn6qg3HlzMQEWt3xk+7Ka04Jo9+RfMDK9ihKTKJX78dNeIClJrWv9TH
	 //pmICWJ/e4W14l0HF9LlXRNNCyntowilT5FMtzIXLP9Oz76szfPJbqfmlleQDLp39
	 C12/38UoSNKCpuoBH6PD9d8ND/EpjHX5q+0YTwIa/mnNI1iRmSJ0ZqWigHSgb5Slph
	 +Nj5i6eSu16gw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 702A482278;
	Thu, 17 Dec 2026 13:33:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E4592E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:19:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D5B6F40C8C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:19:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NqW29clPzccE for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:19:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 32A9540C55
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+ghoker51.protonmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gnVnXgb9
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 32A9540C55
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:19:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 91DB743D29;
 Thu, 17 Dec 2026 12:19:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B68391F01566;
 Thu, 17 Dec 2026 12:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797509992;
 bh=XxhgTVjbarK/AUfbh0vJ94awh4tPalyYw5s8Uqd6NSU=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=gnVnXgb9f/mait+31+5LpMkSoPiqGpFK3xUy4yOVKjMCivIcNWiDdKjEJvqxy8uT0
 s9lNp0ubkjeLFn4YM/EU0lNczb1/8PvN5IzCFchPc+y7VbIrsh6wmXY7d5uWhghBXF
 qEngE/EAgywCFse95kMTPaSzADgpGUVHoBQcrgzHtnJtKdaH5bYobWHnD/MBG7FWoh
 DEcbrF20sNXd2hNUkxML8+V/+dNZGN3k5IMxQ3eU7MhEi2aXwdBJGfM5jBAx5wJW7p
 VP2f9jf4Bzz/JW4YWXdvcpw6GE6R0dVo7KkXNy+1Dj37SHp6kWVIsTZhJPQ7MNqRwE
 S4kdfBLhWYQ/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 32C0754C2C;
 Thu, 17 Dec 2026 12:19:51 +0000 (UTC)
From: Simon Meng via B4 Relay <devnull+ghoker51.protonmail.com@kernel.org>
Subject: [PATCH 0/2] mtd: rawnand: meson: fix NAND identification after reset
Date: Thu, 17 Dec 2026 20:19:39 +0800
Message-Id: <20261217-b4-meson-nand-reset-v1-0-7b14549199e5@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxG4auQrm3iFAHjVQwLhvnVmljMFA0J4
 e6OuvwW763kyAqnU7VSxltdJysIu4rG22BXsKZikr20QULH8cAP+GRsgyXOcMzcRUlybEJbN6B
 SPjMuuvyu5/5vf8U7xvm7om37AJ6yPUt3AAAA
X-Change-ID: 20261217-b4-meson-nand-reset-7b2d2851635e
To: u-boot@lists.u-boot-project.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Arseniy Krasnov <avkrasnov@salutedevices.com>, u-boot-amlogic@groups.io, 
 Simon Meng <ghoker51@protonmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1320;
 i=ghoker51@protonmail.com; s=lx06-pgp; h=from:subject:message-id;
 bh=SnAeOYp/XQigKB0lcIkTupMzsP+utznG2rYIOuQpL3M=;
 b=owEBiQJ2/ZANAwAIAbb8b0UVDum0AcsmYgBrI9NcS6XKlHHDeKtOFwuPZOH5b8XZckLpDH2+Y
 Jqji8aWlT6JAk8EAAEIADkWIQQqIafb7oLS167ZbQ62/G9FFQ7ptAUCayPTXBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQtvxvRRUO6bQr0w//Z/EgEXXF0C/6/Q6hLHHlNLDEPzXrP56
 eFfElQu1M/psYPevbOdlhcV5YHoNQIzkyihQRmpAQFeBmRt3h9WREjQIn1HG6iL7L3Z2HEYgCmu
 6RyZU6RMfs4F+cNZoz8lCRz+1DxULh6AmhheqobXoiwYzuJt7GYKs4igDF+TICnPkfubcWkqHUO
 CI7U8QhNjz8jPBubeK66OO9J1a4RfyxP0dY/FGk8EW9cZ+h7aMWzxB41SsPVZOwxlol92yazlz4
 olxOW5OyY+nc95dAlmA3wUbXn9NpljOBeYmuIJncu6mZTbRLQ/bySAtJrKYI9FINj3DeOPYjEui
 qFj0iXCFiv0TwXLLcs2gzP57SRTiC/e1wEbssjfQd9hHErMGfQYcP9zHbeCV3MJgE/a+Y6BFN/V
 629rsN+IgNHlWUdceOyIq374OlKtdOKrWxqYIuinc5AZxnwoHGJ9xgwlFfnn+WLJd2DTifP101r
 6pi3rZ9kb7IMBkfvc5ri3DbZwRzWjN18HgrgMqhCcKQOW63zXdV0cB6uQt/E4VgW3v8j8XbT64a
 W9sasNB5Vsa+2CI0D7Vngjp61AjpqUxMlqKHzXe+J0ifqaWlSdcZeXCodXODOl224WndCIscbN2
 Q+HldZpFUgRhg8HvIuzST3sbiYatkD1KmUgpS3UVseAQBAU+hq7g=
X-Developer-Key: i=ghoker51@protonmail.com; a=openpgp;
 fpr=2A21A7DBEE82D2D7AED96D0EB6FC6F45150EE9B4
X-Endpoint-Received: by B4 Relay for ghoker51@protonmail.com/lx06-pgp with
 auth_id=1910
X-Original-From: Simon Meng <ghoker51@protonmail.com>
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
Reply-To: ghoker51@protonmail.com
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NAND detection on a Xiaomi LX06 (Amlogic AXG) intermittently fails
with -ENODEV. The Meson driver can issue READID while the chip is
still resetting. During one boot, 1000 consecutive RESET/READID pairs
all returned 00 ff. With a downstream wait after RESET, all 1000
returned the expected ID.

Patch 1 fixes the status polling result so nand_wait_ready() can retry
when the chip is still busy. Patch 2 waits after RESET, reusing the
existing pipeline drain and bounded FIFO wait helpers.

I built the series with s400_defconfig and Meson NAND enabled. I also
exercised the compiled driver under AArch64 emulation with simulated
status reads, including a chip becoming ready on the last poll and a
chip staying busy past the polling limit. The board results above are
from the downstream version.

Signed-off-by: Simon Meng <ghoker51@protonmail.com>
---
Simon Meng (2):
      mtd: rawnand: meson: report busy when status polling times out
      mtd: rawnand: meson: wait for NAND reset to complete before READID

 drivers/mtd/nand/raw/meson_nand.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)
---
base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261217-b4-meson-nand-reset-7b2d2851635e

Best regards,
--  
Simon Meng <ghoker51@protonmail.com>


