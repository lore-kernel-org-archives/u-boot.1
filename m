Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34A8606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 19:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BCxMs3Np;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Vv7WKoOF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9844D80879;
	Tue, 29 Dec 2026 19:54:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yrWw9Z8jBX0s; Tue, 29 Dec 2026 19:54:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 610A480994
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798574076;
	b=f1TzzwvnzRcf46dJ7XqQAKkHU72asxIcIVgG124nyetoifhJS7qDJX4He25Mlsj1Qujw
	 Ivuusd/IguCWEJe15hHrFOsggvMKdQptb9mHV+Hejm+uGi9rzD3s6KRlm8Fzja5C+vbaK
	 0I5Zzt5t10EZZfpPEL7gl8rmK1qxJOQ9iOWrVGBkO3K4+sDLbmjFVabqCjFzKwYNloggK
	 BYEwPmL17B3wem1gYccsETp7u0BTHj9vFzmOar2SO4OSgiS2dVMO0cLEnY1KI6dhy+gE1
	 RBLji8daKpW9iCydFP/4ydFke8LeuKKLJJyspOVPwSOG87Wlv2BV5+WpHwbjVUJhg2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798574076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fOYDWWMK/XnH7opBwkZUbBhDB8EzLaGFZsKPboosyDM=;
	b=Qx79gcyvLYDKlJotmQGd1R3DH3XbYdxnqkeIP5m4Ds7Tl1b7Anxgb4ZaNLBdcDtvB1E+
	 iZF0K97qgJRZBSsXtZ6Zp7stRzuJSQ8Z+oHY8tQG6ngbUYUOq02DYos1htrc454bvTgAB
	 Mo8q9HiUGMvqSmDXY02v05rAWgaBEBf8MUgNuqnkRWJLwq9V5oMb87XXsiezor8UfMk1Y
	 kW7ukTm9BV2yI+LPMW+tc9Ew9nR2HfcRW71Ef1mDqYHjr3Isr/iluGLaptSl5z6Xz3LNR
	 tEUV/LOHKQyFktfez6xvveGzdBuljwm8WNNm3SyPKWudFNNTIJwxMuksstyk3dDnAJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798574076;
	bh=fOYDWWMK/XnH7opBwkZUbBhDB8EzLaGFZsKPboosyDM=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BCxMs3Np7N95RRofaKrmlYX17u/+Qme+3yfEW5enm5yllec+TZzmjE0nRuDDGCIk0
	 VN6EOYbn+vykuiL2hnCVZBinE2PQYJLx/bu8vJdx/P6ivuEoXk0m6YuPGHHQEDO/QL
	 NiGHYpGmdPnhK3bPQmA/vAl/a/wIZ/83KnXS/jYxvHb4Ndc3NIjzPjCpE+8XHwZsS2
	 /P+/OhI0YCGsK9AEWqM+2QtxbKdVvnHSu5HcaEQvd4t5EfLGp4lbk/ZHVe3QAqUYKO
	 i6gDuHX97PQKPmGx+ZU4iw0nejIXw5f/qFFcvh2WSmNwQf0ehQesmB9pBQdRXH8tCu
	 EUzSfYDCl4bYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 610A480994;
	Tue, 29 Dec 2026 19:54:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7478A43
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5AAA9401CD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4a-lku1uwNSy for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 19:54:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1A6DE40127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Vv7WKoOF
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1A6DE40127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:29 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-523fa40cc10so2891472fac.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798574069; x=1799178869;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fOYDWWMK/XnH7opBwkZUbBhDB8EzLaGFZsKPboosyDM=;
 b=Vv7WKoOF+w0dwNQLUGMjm0yTwhUm7YT8EurQul8oDmEBB66OwOUzXAh/Uh2DV1VbGX
 5ngSdcPWw4UsXggDWJqmvFeKTIEjjs7O2Qtn+XQ259a+kkvg7tz1jNlMSEWdkTzLNIyo
 OxRJ8WqG/gkIhylDLpAHz2KQN3ii3xig9wXmI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574069; x=1799178869;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fOYDWWMK/XnH7opBwkZUbBhDB8EzLaGFZsKPboosyDM=;
 b=1EJaF9TWLHUf3GaSdQ3n7cv4kvcHboBgPfWuTOTgCQ1EH1FoxchNV7aV4SPK/JWPsR
 rSAgORO4gRBCXHFmYd0CHAtZqVimke7Mfy6nTDwgSV7VYc5RVWtLQ8o47DDnWh8byZ1S
 lRrFkQ3NByO9JJY/8xuVZNrzQ2A85A0j+gtnX0ZRTyyA8ExwwvOTEa2RI+kugCQ3kYhd
 fo2rW09ltSKsFo+BSqlFeHHfr3Cre4oDwx4LDrGWvvxHdtw1YIqUxdYlxWeYLkBGG6k6
 QmGi14niz2rM7qMWV4Qswfz7OhEwzRdc2duZ/Plxyu+rfhJPdXEhWt6qyVCpXMlOoCoK
 URNw==
X-Gm-Message-State: AB4q+uFDyPEvScOCfy1x7NFnDhKb/aHauIkRay5NzL2izGBU2V6Thz9v
 AQafVieNdkmCoeDPSMt9RSHbqKXwJBAkwkoPYMvlLwbiaeq96rRw6Ut4dtgud9uYzfiD+htpqJ9
 ArQdSeay1UQ==
X-Gm-Gg: AZFdTZcNhwcTfJ1JawevPt0otqjLhuDvJamUwdWn7bKvXoE23drW3vS06IuCvpViMJA
 njzRse404o6MVR/jijveTUnecyaKt8nJPT9CemqLoJbwIhM+G4tI/eZ9tTIYNI3HEtvI4z2GCq7
 6N7oPUAz7uDq1jpRqu7oKTFiVCvmJMQyvlZm0pgCkrYJI2nbtaSBA9TcnUgz1gni38r/4KWhoUo
 I0kML69cLXyi0Dz+CjfOrJhsvSLltPru3HIuHzIWBeDAEEp5ED+4vBh411G5dbvHfivGfES8INQ
 qXnslju7lgkz8aMZzIVcuHys/C23yddoZV7vdHHEWWjVKug7Lez9/kjq535I/kaTzptm/DxRuJJ
 rV3StS94fbjrR4TboX2pvjDLgh5td1PhSBfZqTmSfwYVMTkigyJQjTSO7Jdt+3+AXkp1SX38nl7
 1z5Urc02ddKXOyAGZ1UV02z+FilBHK8klZcIg/g/xsY44AmfVMcWHyOeJ3QCvWV73vnFPaGiNny
 Nn8cTcP/hemIvEcBtox3wytIkjoiGXiydeAPxXzImEN4vx6bm2zAp7sTN0w8yDrySk6np/oLdmZ
 P7xqDNGzxTGqG1rWjb7W+Y60A9lz9jkINSBWJXwoVLSRNsKG0S6qJLejHWo4WBdxNZguVm6yaCP
 RzCrbthtWGsfqF36IVbE7+WFR/a2Toqn/ry+gTNaV33YTQn/XnfVSMos10rErUhMT/OHi2CNZqi
 JUwjHh5IuD48IlUPzXfRkw1c/LiOm03ACadDsBunSM6rNBlxVVLDqfSqgmnIDol0//o1Vo0uceF
 aYY
X-Received: by 2002:a05:6871:438e:b0:485:d1ab:7938 with SMTP id
 586e51a60fabf-51a7702d087mr18265590fac.25.1798574068843; 
 Tue, 29 Dec 2026 11:54:28 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-521d45e3e31sm15730090fac.16.2026.12.29.11.54.28
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:54:28 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 2/4] CI: Dockerfile: Make more use of "make -s"
Date: Tue, 29 Dec 2026 13:49:24 -0600
Message-ID: <20261229195424.4023286-3-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229195424.4023286-1-trini@konsulko.com>
References: <20261229195424.4023286-1-trini@konsulko.com>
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we move to building our containers in CI, we start to care about
the amount of output the job makes as that gets logged and we don't want
to grow so large we stop logging the output. Our primary culprit is that
all of the projects we build, most do not pass the silent flag to make.
We don't need most output ourselves, just errors. Use "make -s"
throughout. In the few places where we hadn't also been passing
"-j$(nproc)" as well already, pass that too.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
 tools/docker/Dockerfile | 47 +++++++++++++++++++++--------------------
 1 file changed, 24 insertions(+), 23 deletions(-)

diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index 4314568f561f..2a2a9516116d 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -171,13 +171,13 @@ RUN wget --quiet --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/
 	TARGET_STRIP=/opt/gcc-${TCVER}-nolibc/aarch64-linux/bin/aarch64-linux-strip \
 	TARGET_NM=/opt/gcc-${TCVER}-nolibc/aarch64-linux/bin/aarch64-linux-nm \
 	TARGET_RANLIB=/opt/gcc-${TCVER}-nolibc/aarch64-linux/bin/aarch64-linux-ranlib && \
-	make -j$(nproc) && \
+	make -sj$(nproc) && \
 	./grub-mkimage -O arm64-efi -o /opt/grub/grubaa64.efi --prefix= -d \
 	grub-core cat chain configfile echo efinet ext2 fat halt help linux \
 	lsefisystab loadenv lvm minicmd normal part_msdos part_gpt reboot \
 	search search_fs_file search_fs_uuid search_label serial sleep test \
 	true && \
-	make clean && \
+	make -sj$(nproc) clean && \
 	./configure --target=arm --with-platform=efi \
 	CC=gcc \
 	TARGET_CC=/opt/gcc-${TCVER}-nolibc/arm-linux-gnueabi/bin/arm-linux-gnueabi-gcc \
@@ -185,13 +185,13 @@ RUN wget --quiet --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/
 	TARGET_STRIP=/opt/gcc-${TCVER}-nolibc/arm-linux-gnueabi/bin/arm-linux-gnueabi-strip \
 	TARGET_NM=/opt/gcc-${TCVER}-nolibc/arm-linux-gnueabi/bin/arm-linux-gnueabi-nm \
 	TARGET_RANLIB=/opt/gcc-${TCVER}-nolibc/arm-linux-gnueabi/bin/arm-linux-gnueabi-ranlib && \
-	make -j$(nproc) && \
+	make -sj$(nproc) && \
 	./grub-mkimage -O arm-efi -o /opt/grub/grubarm.efi --prefix= -d \
 	grub-core cat chain configfile echo efinet ext2 fat halt help linux \
 	lsefisystab loadenv lvm minicmd normal part_msdos part_gpt reboot \
 	search search_fs_file search_fs_uuid search_label serial sleep test \
 	true && \
-	make clean && \
+	make -sj$(nproc) clean && \
 	./configure --target=loongarch64 --with-platform=efi \
 	CC=gcc \
 	TARGET_CC=/opt/gcc-${TCVER}-nolibc/loongarch64-linux/bin/loongarch64-linux-gcc \
@@ -199,13 +199,13 @@ RUN wget --quiet --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/
 	TARGET_STRIP=/opt/gcc-${TCVER}-nolibc/loongarch64-linux/bin/loongarch64-linux-strip \
 	TARGET_NM=/opt/gcc-${TCVER}-nolibc/loongarch64-linux/bin/loongarch64-linux-nm \
 	TARGET_RANLIB=/opt/gcc-${TCVER}-nolibc/loongarch64-linux/bin/loongarch64-linux-ranlib && \
-	make -j$(nproc) && \
+	make -sj$(nproc) && \
 	./grub-mkimage -O loongarch64-efi -o /opt/grub/grubloongarch64.efi --prefix= -d \
 	grub-core cat chain configfile echo efinet ext2 fat halt help linux \
 	lsefisystab loadenv lvm minicmd normal part_msdos part_gpt reboot \
 	search search_fs_file search_fs_uuid search_label serial sleep test \
 	true && \
-	make clean && \
+	make -sj$(nproc) clean && \
 	grub_cv_cc_mcmodel=no ./configure --target=riscv64 --with-platform=efi \
 	CC=gcc \
 	TARGET_CC=/opt/gcc-${TCVER}-nolibc/riscv64-linux/bin/riscv64-linux-gcc \
@@ -213,13 +213,13 @@ RUN wget --quiet --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/
 	TARGET_STRIP=/opt/gcc-${TCVER}-nolibc/riscv64-linux/bin/riscv64-linux-strip \
 	TARGET_NM=/opt/gcc-${TCVER}-nolibc/riscv64-linux/bin/riscv64-linux-nm \
 	TARGET_RANLIB=/opt/gcc-${TCVER}-nolibc/riscv64-linux/bin/riscv64-linux-ranlib && \
-	make -j$(nproc) && \
+	make -sj$(nproc) && \
 	./grub-mkimage -O riscv64-efi -o /opt/grub/grubriscv64.efi --prefix= -d \
 	grub-core cat chain configfile echo efinet ext2 fat halt help linux \
 	lsefisystab loadenv lvm minicmd normal part_msdos part_gpt reboot \
 	search search_fs_file search_fs_uuid search_label serial sleep test \
 	true && \
-	make clean && \
+	make -sj$(nproc) clean && \
 	./configure --target=i386 --with-platform=efi \
 	CC=gcc \
 	TARGET_CC=/opt/gcc-${TCVER}-nolibc/i386-linux/bin/i386-linux-gcc \
@@ -227,10 +227,10 @@ RUN wget --quiet --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/
 	TARGET_STRIP=/opt/gcc-${TCVER}-nolibc/i386-linux/bin/i386-linux-strip \
 	TARGET_NM=/opt/gcc-${TCVER}-nolibc/i386-linux/bin/i386-linux-nm \
 	TARGET_RANLIB=/opt/gcc-${TCVER}-nolibc/i386-linux/bin/i386-linux-ranlib && \
-	make -j$(nproc) && \
+	make -sj$(nproc) && \
 	./grub-mkimage -O i386-efi -o /opt/grub/grub_x86.efi --prefix= -d \
 	grub-core normal echo lsefimmap lsefi lsefisystab efinet tftp minicmd && \
-	make clean && \
+	make -sj$(nproc) clean && \
 	./configure --target=x86_64 --with-platform=efi \
 	CC=gcc \
 	TARGET_CC=/opt/gcc-${TCVER}-nolibc/x86_64-linux/bin/x86_64-linux-gcc \
@@ -238,7 +238,7 @@ RUN wget --quiet --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/
 	TARGET_STRIP=/opt/gcc-${TCVER}-nolibc/x86_64-linux/bin/x86_64-linux-strip \
 	TARGET_NM=/opt/gcc-${TCVER}-nolibc/x86_64-linux/bin/x86_64-linux-nm \
 	TARGET_RANLIB=/opt/gcc-${TCVER}-nolibc/x86_64-linux/bin/x86_64-linux-ranlib && \
-	make -j$(nproc) && \
+	make -sj$(nproc) && \
 	./grub-mkimage -O x86_64-efi -o /opt/grub/grub_x64.efi --prefix= -d \
 	grub-core normal echo lsefimmap lsefi lsefisystab efinet tftp minicmd && \
 	rm -rf /tmp/grub-2.16
@@ -246,7 +246,7 @@ RUN wget --quiet --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/
 RUN wget --quiet --retry-connrefused -O - https://download.qemu.org/qemu-10.1.2.tar.xz | tar -C /tmp -xJ && \
 	cd /tmp/qemu-10.1.2 && \
 	./configure --prefix=/opt/qemu --target-list="aarch64-softmmu,arm-softmmu,i386-softmmu,loongarch64-softmmu,m68k-softmmu,mips-softmmu,mips64-softmmu,mips64el-softmmu,mipsel-softmmu,ppc-softmmu,riscv32-softmmu,riscv64-softmmu,sh4-softmmu,x86_64-softmmu,xtensa-softmmu" && \
-	make -j$(nproc) all install && \
+	make -sj$(nproc) all install && \
 	rm -rf /tmp/qemu-10.1.2
 
 # Build OP-TEE for qemu_arm64
@@ -260,7 +260,8 @@ RUN git clone --depth=1 https://github.com/OP-TEE/optee_os.git /tmp/optee_os \
 		CFG_RPMB_WRITE_KEY=y CFG_RPMB_TESTKEY=y \
 		CFG_CORE_HEAP_SIZE=524288 \
 		CFG_REE_FS=n CFG_CORE_ARM64_PA_BITS=48  \
-		CFG_TEE_CORE_LOG_LEVEL=2
+		CFG_TEE_CORE_LOG_LEVEL=2 \
+		-sj$(nproc) all
 
 # Build fiptool, bl1 and fip for fvp and qemu_arm64
 RUN git clone --depth=1 -b mbedtls-3.6 https://github.com/ARMmbed/mbedtls.git /tmp/mbedtls
@@ -268,14 +269,14 @@ RUN git clone --depth=1 https://git.trustedfirmware.org/TF-A/trusted-firmware-a.
 	-b v2.13.0 && \
 	cd /tmp/tf-a/ && \
 	make CROSS_COMPILE=/opt/gcc-${TCVER}-nolibc/aarch64-linux/bin/aarch64-linux- \
-		PLAT=fvp BL33=/dev/null -j$(nproc) all fip && \
+		PLAT=fvp BL33=/dev/null -sj$(nproc) all fip && \
 	mkdir -p /usr/local/bin /opt/tf-a/vexpress_fvp && \
 	cp tools/fiptool/fiptool /usr/local/bin && \
 	cp build/fvp/release/fip.bin build/fvp/release/bl1.bin \
 		/opt/tf-a/vexpress_fvp/ && \
 	rm -rf build/fvp && \
 	make CROSS_COMPILE=/opt/gcc-${TCVER}-nolibc/aarch64-linux/bin/aarch64-linux- \
-		PLAT=fvp BL33=/dev/null TRANSFER_LIST=1 -j$(nproc) all fip && \
+		PLAT=fvp BL33=/dev/null TRANSFER_LIST=1 -sj$(nproc) all fip && \
 	mkdir -p /opt/tf-a/vexpress_fvp_bloblist && \
 	cp build/fvp/release/fip.bin build/fvp/release/bl1.bin \
 		/opt/tf-a/vexpress_fvp_bloblist/ && \
@@ -291,12 +292,12 @@ RUN git clone --depth=1 https://git.trustedfirmware.org/TF-A/trusted-firmware-a.
 		EVENT_LOG_LEVEL=10 \
 		MBOOT_EL_HASH_ALG=sha256 \
 		MBEDTLS_DIR=/tmp/mbedtls \
-		-j$(nproc) all fip && \
+		-sj$(nproc) all fip && \
 	mkdir -p /opt/tf-a/qemu_arm64_fw_handoff_tfa_optee && \
 	cp build/qemu/release/fip.bin build/qemu/release/bl1.bin \
 		/opt/tf-a/qemu_arm64_fw_handoff_tfa_optee/ && \
 	make CROSS_COMPILE=/opt/gcc-${TCVER}-nolibc/aarch64-linux/bin/aarch64-linux- \
-		PLAT=sun50i_a64 -j$(nproc) all && \
+		PLAT=sun50i_a64 -sj$(nproc) all && \
 	mkdir -p /opt/tf-a/pine64_plus && \
 	cp build/sun50i_a64/release/bl31.bin /opt/tf-a/pine64_plus/ && \
 	rm -rf /tmp/optee_os && \
@@ -310,7 +311,7 @@ RUN wget --quiet -O - https://developer.arm.com/-/cdn-downloads/permalink/FVPs-A
 RUN wget --quiet -O - https://github.com/pengutronix/genimage/releases/download/v14/genimage-14.tar.xz | tar -C /tmp -xJ && \
 	cd /tmp/genimage-14 && \
 	./configure && \
-	make -j$(nproc) && \
+	make -sj$(nproc) && \
 	make install && \
 	rm -rf /tmp/genimage-14
 
@@ -319,7 +320,7 @@ RUN git clone https://github.com/stefanberger/libtpms /tmp/libtpms && \
 	cd /tmp/libtpms && \
 	./autogen.sh && \
 	./configure && \
-	make -j$(nproc) && \
+	make -sj$(nproc) && \
 	make install && \
 	ldconfig && \
 	rm -rf /tmp/libtpms
@@ -329,21 +330,21 @@ RUN git clone https://github.com/stefanberger/swtpm /tmp/swtpm -b v0.10.1 && \
 	cd /tmp/swtpm && \
 	./autogen.sh && \
 	./configure && \
-	make -j$(nproc) && \
+	make -sj$(nproc) && \
 	make install && \
 	rm -rf /tmp/swtpm
 
 # Build coreboot
 RUN wget --quiet -O - https://coreboot.org/releases/coreboot-25.03.tar.xz | tar -C /tmp -xJ && \
     cd /tmp/coreboot-25.03 && \
-    make BUILDGCC_OPTIONS="--mirror" crossgcc-i386 CPUS=$(nproc) && \
+    make -s BUILDGCC_OPTIONS="--mirror" crossgcc-i386 CPUS=$(nproc) && \
     make -C payloads/coreinfo olddefconfig && \
-    make -C payloads/coreinfo && \
+    make -s -C payloads/coreinfo && \
     make olddefconfig && \
     echo CONFIG_GENERIC_LINEAR_FRAMEBUFFER=y | tee -a .config && \
     echo CONFIG_USE_OPTION_TABLE=y | tee -a .config && \
     make olddefconfig && \
-    make -j $(nproc) && \
+    make -sj $(nproc) && \
     sudo mkdir /opt/coreboot && \
     sudo cp build/coreboot.rom build/cbfstool /opt/coreboot/ && \
     rm -rf /tmp/coreboot-25.03
-- 
2.43.0

