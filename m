Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAAD606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UyVQyIQU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/sKdWK3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B58F81E82;
	Thu, 10 Dec 2026 16:08:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H3Qce_LHcSgJ; Thu, 10 Dec 2026 16:08:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E16EB8129B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796918894;
	b=aHFHJ3sjd7HElxD1B7Qypi2/83BoBOGtLkvCEezkhSzTGT4zjCs/MiUZY9W9Tas7GHAU
	 yNPKqC4m2pvYDJ4HNV4Y3W8m3oWxpZaV4KZjnNeVIxi9Lhtqxf+Ru1O4cH5IYK4NjH6W4
	 tNDbVaSdoGizcuWhg5Ik+GrxYOGmwfeRDSPbZPmWmHU3wGBE74l/wCguf+rUOxXyOn/+R
	 GsiaUoGF7Zl3SKDxZ43oingCPibfnTXqg0XpBptm+h7rX7mGSFFoMpu2VUwFuhMHrce1e
	 u7QLabinwFpuXcbhuGD5TKfExyOqG5QYEQB4lFNGSMUk7uzCVKUQWnohOPARo1SUwrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918894;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ssx/j3uLqLESt1vfTCUGrn12nC7tyfNWphXYc314dw8=;
	b=IbE4fIHY7HD0iGFXU1i6FkF6W0Gncfjgi3g32uuoGQka9mqR3KFr9uSKFzUJMikkyCT9
	 K51M7N3hZu5L2KPgJHydJ2+HmmFmNyfF51BVHa7f5ZWGEorOa2WkTu0wBTNFzmXQsxn7e
	 COvL9IeYvYWnXOp04TW4/tuwFRdvik9eBRD5YvA+lyjz812LTbVDrfM1ficDBHL7TARRe
	 PHc1C/JuE5PpO2KLRg1tg1skE4vyMgFVp+aKBpMjF+1MhR1JhIzt2JhT9A/026yVU5bSt
	 PRhLvuA8HkyY8Has8M3wUC+KjsN/mWa6HfnFWbFMKkh9eeZlFSJmqJNYOz236j+iCYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796918894;
	bh=ssx/j3uLqLESt1vfTCUGrn12nC7tyfNWphXYc314dw8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UyVQyIQUFjCeDoumHk0GaqFBhY8k+D3seQJJ/6IrCh0dr/XIObhlpSwB4T9MupEpV
	 dm1mqrKqWj84nmPySr2Hq7SYhAEJ3/k8yy/Mk+n7O1JyI1wglMI/enDjE5WCYhFcjZ
	 KY946iw2UcUKaG/0u0TgS1u6ReJw7x5K5J6Vf7DvvBIeqTz4Ai0c1K1x3YKJs/TAgK
	 MybyGrAgWn2Am1SqGAW05hyW9t0CngGyas4LmtxtlcqdiWbgD/JWg3AajyMaNBHLdD
	 9igCqw8dNn7BGfJJelMJCOHROEt1XFgtJAaSMmvd0NzPa/qbh8X5rbEpzGDG6dVW7+
	 0JJfDNfr7H0fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E16EB8129B;
	Thu, 10 Dec 2026 16:08:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D73C372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:08:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6FC77404F8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:08:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cJgiNjMfGx-9 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:08:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C2682403C5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=S/sKdWK3
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com
 [IPv6:2607:f8b0:4864:20::1331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C2682403C5
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:08:09 +0000 (UTC)
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-387486ad5abso4432700eec.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796918889; x=1797523689;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ssx/j3uLqLESt1vfTCUGrn12nC7tyfNWphXYc314dw8=;
 b=S/sKdWK3YhYIVmUgfaFjMGPeCsuuroMADNMmdaaGigBkUTa4o+if/LdIne08JKKZwP
 z3vJkh16u/CBY52L4daGxARza5rResHqTQvIKsON9wWxphphueEL0DVH6dbY+YV7tOxC
 UdPpQBdF1yjbSUipuZn/Sj2CA2xK3OtUGF3XdO1IjHznZkHUsRJ5WWNfuin2XM0gRmKR
 kGqr7h98fUn3OD0uLgWg86HQemLaP3znmU8PbHPoGCNXv3EgsQrZGGzTqVU4IJ7NRez2
 d8jwHrrIliMJ0XrltFKXH57Ylxqs6QfRDfN6ROTdyuekBs3YhEf3UPM168VPjzV78N3+
 LC6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796918889; x=1797523689;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ssx/j3uLqLESt1vfTCUGrn12nC7tyfNWphXYc314dw8=;
 b=CmEx/c2gk3tbgY7PuiTpPvIz/znk/RzAnmOfYzN7XZ8TCp6bzMYRL5DZbhGZbRiG3D
 AWsD/m+AMYm/M0Mwh4TUKXpozqSB1ZdZFkBFsUTfYh1RiNm6uhUusnA8GWvfQ3/SCw1a
 Om4A1bnq1HJ3X8i26wA/OQd4V6e4AcMz0fcJlliPxkYKbAG9L2dTGN9kKPvNo3PXbuJX
 3ezv+s3wcJZIWXGuZKWhVEIoVp2ov0/EB8yi/zMU7bPpOAI/EszeRwmPqiQsvBvwBOOM
 RODXR/FaXY4Zdcd8VaZX87S27+EncziVLOXmEF43ygXSyrEy8yZNaiJmmX9HWcWG2Dfw
 8Qbg==
X-Forwarded-Encrypted: i=1;
 AL+hErF11zM1w6hdjXeRzKMkPeIFofZYGwR4Ry/7UMp7joGzrtVb2zWV5gqq7ueGsV3Wfn8zj7BXTOY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHQ9rG/JmyYNj2V99ojaOVHBC/0+/+QWSio5gPmyDNbTmZzh4b9
 xfDU5gZ/mHCBAqdkar5nt8WvoAnOd6+L6IRqYnEdSmTACeesybWDdTjZ
X-Gm-Gg: AZFdTZe9JKVZGVHCE0XErSeGmisXd2J11matU4ffi1s8HwRPcPB8tdeoxXG6vlOQGVo
 FaDtuaxBiGJMjOHLJJS7mio9OBELff7XmN0tEnO9kLOmGI08xulz9h71LQrfO4v9sk3sQ3JZMxg
 z1G6JCNevox9czhVUhkLXjgoYdGtJJsyQC6asU1T4aXj6vXY4elSTUSIVugVNhii3E1SfCTou2c
 XBSSfSeC6ywh6V4sYCNUuhqBGwCyLq4joDSYShfePOyDe2goW7A36GhFJMfBNmT7aQ7RiGs+lnw
 qhcqVvU4VbSmy4apG8WRTDTB0ANx7I+2ng/AR2ADjX73HAzR4hrVX9Cdp8OAKy22aXwDVNmyM/v
 5WsjrcA8g5CVwKYF0qexnagDwhK+hRAPd7bATHuBU+3lAFldyB8E6be5rZleuXJb6TPfYItyY/C
 VViMFGzebj4GR/LNDElk8n1UjM6K4ItVruuI3Hs8lJpsrIlxK0FnKNFY8cc/cbNBfiIYV8ulv0K
 GFEvJaVcgGoNxKrmkIoiyXmJlvAjALvzB9ngWyMDlFTh8GkT6zF/eJRfTxxqJsk88LzF/C82V4Q
 Znd9dKyswy2RwUBtkQtCeTsr3yVZ0yVAAi55Q3BkYCMl0Sr3CrGqvtjavV/DwniFex8S+67UQ+k
 =
X-Received: by 2002:a05:7301:1929:b0:389:a95f:28ed with SMTP id
 5a478bee46e88-389bc560537mr6039964eec.11.1796918888425; 
 Thu, 10 Dec 2026 08:08:08 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef6ada5sm20658580eec.10.2026.12.10.08.08.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:08:07 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>
Cc: Weihong Guan <weihong.guan@gmail.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] usb: kbd: don't crash when stdin isn't set
Date: Thu, 10 Dec 2026 16:07:46 +0000
Message-ID: <20261210160748.1568217-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

probe_usb_keyboard() looks for its device name in the "stdin"
environment variable, with strstr() (CONSOLE_MUX) or strcmp(), but
env_get() returns NULL when "stdin" isn't set, and both then
dereference it. With SYS_CONSOLE_IS_IN_ENV (the default with
CONSOLE_MUX, so with VIDEO) and without SYS_CONSOLE_ENV_OVERWRITE,
console_init_r() leaves "stdin" unset when the environment has none,
and "usb start" crashes as soon as it finds a USB keyboard:

  "Synchronous Abort" handler, esr 0x96000010, far 0x0

Seen on an out-of-tree RK3588 laptop with VIDEO and USB_KEYBOARD,
whose board header, like most RK3588 and RK3568 ones, sets stdout and
stderr but not stdin; no in-tree board enables that combination today.
Reproduced on sandbox with the "stdin" lines taken out of
board/sandbox/sandbox.env: "usb start" ends in a segmentation fault;
with this change it completes and the keyboard is registered.

Without "stdin", nothing asked for the keyboard as an input: register
it and leave the console as it is, as input_stdio_register() does.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---

Notes:
    Tested on sandbox (NO_SDL=1), main at v2027.01-rc4:
    - "stdin" removed from the default environment: "usb start" segfaults
      without this patch, completes with it (usbkbd registered, stdin
      still unset, the console on serial).
    - "ut dm usb_keyb" with stdin=serial,usbkbd: passes with and without
      this patch.

 common/usb_kbd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/common/usb_kbd.c b/common/usb_kbd.c
index 25d8a0dff..d4b7ce38c 100644
--- a/common/usb_kbd.c
+++ b/common/usb_kbd.c
@@ -629,6 +629,8 @@ static int probe_usb_keyboard(struct usb_device *dev)
 		return error;
 
 	stdinname = env_get("stdin");
+	if (!stdinname)
+		return 0;
 #if CONFIG_IS_ENABLED(CONSOLE_MUX)
 	if (strstr(stdinname, DEVNAME) != NULL) {
 		error = iomux_doenv(stdin, stdinname);

base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
-- 
2.47.3

