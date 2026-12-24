Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE15F606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 07:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ncpUzLQK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWsSa8OH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F233040D26;
	Thu, 24 Dec 2026 07:06:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WmC9jLgmv1-E; Thu, 24 Dec 2026 07:06:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 10F7540D08
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095975;
	b=tGn7SXKafUMYX4s0LiHdlwFtqyGEmIfPXREiVXS+SyhwssD1wsV04beqV2dxLm7Qaqf1
	 ZCCWcdqCSaa+coFGWFcHtGrtuJZTzTioWnPQkGpgu2Zr/3q+SOnNsEJH2rSqo9csSdeXC
	 21FsEEawOvd3A2sQxR6EakiqZlCElJPT55KM/nKXQF5WbQeWZnWos1pWjEDG9xz0wBTHM
	 PwHPjGeW+hsehNQObwXX+41E9Dr8NqJoNMbND3HFTJO6lB0EbIYG/vpqcbLxtrElqL39h
	 E8laP4osMS0T0HoTAm1lyUdOn+Ufu0CN+GZNpOhOVMfhn+cGVP+jHxs5B/iM30BZo1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095975;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ux79xxWVtvaejKF+Rak4lqMNQ2Vdk5RsHGx/KKXtF+0=;
	b=p/pq/Z5t0/6Oe+Ft36JqInaIi08AopqeTuQ5DWE3yydpynCeiEdZP7z5s4m5pGcoCpK+
	 yPkfFsVO35lx7fRb6dr4BxblfLBQyCWXfxYs41YNBNZB/lmkfkpi/29677VWD5cjZuU8G
	 xXvT9KGajab6JQXzW4BEZT8tLW4gOhFZrZSCJniBOUPbQZR5jOQTfUORdzNJnCY/hrZ2u
	 hxEEoAbgjl5412HHdl8085ZqkBNmozwBsoLMAuS8oRIFWzj224zyudd4pVoklg/HprC+3
	 bpRuLpLrq2rrQur/iNWJbxe0I39sBcAj82NrSxDINq6R/EQ3sEhWG5bfuJ1UElGBGRQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798095975;
	bh=ux79xxWVtvaejKF+Rak4lqMNQ2Vdk5RsHGx/KKXtF+0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ncpUzLQKsX95AjXbFFfGKZewLKg6HrVpRmy1djMPUQL8rPYoZyE7Oj1YwkYng5E3+
	 rM2TXSSekI1rrxZhpzaNb2r8NUjz0X/ZwhqSqmfKZX+tLfuu+g3D7kZNlc4TlzFwDs
	 dpK4SriKYBtiN+WmigM07VsKUQ411Mu+ZcHmKCqjEjvU6pgXn/ElO9MjqjLgkLGlwT
	 MBM3BLgJLVwvDQ5AwTe7ok+oRA3gSPia1c1Ao710LrNE7ieUl1zobtZhyIkJ/17Xgc
	 gkR6du9jR0nyvpZ7wGfz+SkUqbghcAUX8n3FR1Rr7VDENxQ/oGc+12ol7BOgesOHpH
	 XXrMlnvhkoLoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 10F7540D08;
	Thu, 24 Dec 2026 07:06:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 457022A8
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:06:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2B5AF60B8B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:06:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id trMniJJUUBFK for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:06:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5C69060BA6
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=linusw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=kWsSa8OH
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5C69060BA6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:06:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3F47160A65;
 Thu, 24 Dec 2026 07:06:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A736C1F000D9;
 Thu, 24 Dec 2026 07:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798095970;
 bh=ux79xxWVtvaejKF+Rak4lqMNQ2Vdk5RsHGx/KKXtF+0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=kWsSa8OHHFeZyO/oZczsyN6zDe+pGiUvc9a51MrKHI4yaD6uBrmxdsBEhhuMVRwyz
 ScrutqXqyiHzTXyLM0fujdKdz45rNts6ar7IpJT0PQP4aXQ1eb2bgsQQ4NW4rYk5/f
 Rr2b6QO1FOHz4BY8ern8qCADucG9Y7diFPNMlJkI2KgrKl3G6z/4lo1xrIUAE1OGfX
 X6zM0JwO3OnvPMjNIT2p8+vRrOuOxwWymHtgRZO+Bgx47tVQQ2jDTU7O57bZnh1eLB
 wAbPViq9a8HcZMPo00LosHkZbWvSk1aGbO44KORwz+36trsI+Ml3i18JVIgppNnYj2
 ayDHEWIA3zrpg==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 24 Dec 2026 08:06:05 +0100
Subject: [PATCH v3 1/2] configs: stemmy: Disable the ARM32 GRUB workaround
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-stemmy-no-grub-workaround-v3-1-f72135b989f2@kernel.org>
References: <20261224-stemmy-no-grub-workaround-v3-0-f72135b989f2@kernel.org>
In-Reply-To: <20261224-stemmy-no-grub-workaround-v3-0-f72135b989f2@kernel.org>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Stemmy boots via systemd-boot and does not need compatibility with
GRUB versions older than 2.04. Disable the workaround so that EFI
ExitBootServices() leaves the caches enabled instead of calling
cleanup_before_linux().

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 configs/stemmy_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stemmy_defconfig b/configs/stemmy_defconfig
index 982eeab391c0..b34a8c8c7190 100644
--- a/configs/stemmy_defconfig
+++ b/configs/stemmy_defconfig
@@ -14,6 +14,7 @@ CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x100000
 CONFIG_DEFAULT_DEVICE_TREE="st/ste-ux500-samsung-janice"
 CONFIG_SYS_BOOTM_LEN=0x4000000
 CONFIG_SYS_LOAD_ADDR=0x100000
+# CONFIG_EFI_GRUB_ARM32_WORKAROUND is not set
 CONFIG_BOOTSTD_FULL=y
 CONFIG_OF_BOARD_SETUP=y
 CONFIG_BOOTCOMMAND="bootflow scan -lbG"

-- 
2.56.1

