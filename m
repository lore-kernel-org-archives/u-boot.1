Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB4A606A692
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZDgjuVJO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiLSAOK/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E83E440EE9;
	Thu, 17 Dec 2026 08:37:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b56ZxUQfvukt; Thu, 17 Dec 2026 08:37:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 668D140CEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496623;
	b=TOENmn+baoKethlWT5XelmUQ7w3LtSKjs1ayebPltv093Xkzgy8IXt6I2GUzO6fURvvl
	 5cPASUDubvL9LiBpcqbzdj19ta/FpxEl5u1KZK3WHRWDdqEbJZAs2bgaONmZZDkgpcPMh
	 SeExukkOFeE654PWxyPfyrMBTYoiUrNnCck5vg73ZHaKmnkC07F47zwlGJxsurGFGMpHr
	 KsZZM453Fkmbe5nsdUKO5ClUbFmWka7EmZ54G41O4M/QWT+zDAjBZG+Z/i5wyzO5Xvu5I
	 +Y1LwZa1/LOEa+iCLXTZYHqpXWX1Xvypv6vdSre1ufRLh+TX9clRmMVDQ0az1yLXM/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W6/vtaZ9oLKKNCPiQ5GAaUtCBd3qjZDmTjzHxSI6Uq8=;
	b=rQJummk7hq+VwP+JDgsboZOIElr6nC7KWBSM1zfkzYLV7LWImXppumUQk8P7/axSaYar
	 8JRiF5394hnCCQ+rHwdv0JVz48RzAXAJAI1+pcqMQXqCDtOuTesSZur8AxFK7FJptm6NA
	 Z/kXUKF/e6KUJj2YYkT5cmuFV62hPfjLYKb5QRCniXU/cbcTM3d/hPZaFuDRN09+R9eR8
	 pO9ndwAPa78reLwpmLdjKXDDsuTrPCIaBz3wXTLqplYSXQcbWNphxoNIRjyCYFeFjV4Nq
	 tvsVd7BYh9ByuV0D2FIraDEL9q8SMviqQVX6IxbC7/D37TzCpV54F6YVnLrBC4PoHRw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496623;
	bh=W6/vtaZ9oLKKNCPiQ5GAaUtCBd3qjZDmTjzHxSI6Uq8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZDgjuVJOSLocbN1vjoXrvAc3NfVngKJRyCR72C2awtqEnQYBToBbVZTXa1wnO7eX7
	 y0IBZUYVcwHtrDsgIZw9ro5IjdJAdNR3s1I2dWW1yQ8x4ygNsCpB3bo2v/eDSrgytG
	 075okItEYla04b5HKO88+YulBl79bp/YTpNbHX1TIZVVMloPiaNO0eyYuGmzDtzqVV
	 8SENRMN0s/9iQ7j5WpH5Hpg1wKCiJ6lp+0jnCzZHJOOgOZEjaB352fXxuzqLaEJuwk
	 dDRodShktmIwDWAbuQJZSlQfjf8iiLhMgZ23GVuNALDpOIU98koD/nJcWULdUDr/7J
	 BLfloX+Fw4N1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 668D140CEB;
	Thu, 17 Dec 2026 08:37:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7444ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:37:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 59A9F81253
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:37:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vh7KX7dQYPK5 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:37:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2FD1A8122F
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=jiLSAOK/
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2FD1A8122F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2BB3C61B10;
 Thu, 17 Dec 2026 08:36:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD29B1F00936;
 Thu, 17 Dec 2026 08:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496617;
 bh=W6/vtaZ9oLKKNCPiQ5GAaUtCBd3qjZDmTjzHxSI6Uq8=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=jiLSAOK/yXxyYcQnZOGUBOkGJjGWWrG75fhd5MC4jk2+jdYhDEZBU/Hc4yc5rN+Ry
 VR3Xkeq2lJ8/G5tzUfcJmcO+bJ7Ms1l5YN8XpWdtIrYvH50Yg2V92Lw4U/TqNNVWD5
 bUvs5dctTY6h+lS2fz4lDHiGUlTuXjM32HtZT4JxoDDkrrU3c2iHJq23kSAmZ4OG5Z
 mb+SGHvdz/AjiwPVG2gDsw35IWzeUIA5BQ/+otXTpuqMSm1YiROVvGz5snLpj5fDud
 BpDI35MeSXynq3MrzNZf13cpyOxs4/kGEOnGbVP2FR5AH+EWHbul1OVNMUXHkdqicW
 YLiY0i/I8YTFg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RESEND v5 5/7] qcom_defconfig: Enable reboot-mode
 support in qcom_defconfig
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: sjg@chromium.org, trini@konsulko.com, casey.connolly@linaro.org, 
 neil.armstrong@linaro.org, sumit.garg@kernel.org, seanga2@gmail.com, 
 alchark@flipper.net, lucienzx159@gmail.com, daniel@makrotopia.org, 
 michal.simek@amd.com, nathbappai@gmail.com, Michael.Srba@seznam.cz, 
 jbx6244@gmail.com, marcello.bauer@9elements.com, anshuld@ti.com, 
 tan.siewert@9elements.com, james.hilliard1@gmail.com, 
 u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io
In-Reply-To: <20261009181252.2334254-6-aswin.murugan@oss.qualcomm.com>
References: <20261009181252.2334254-1-aswin.murugan@oss.qualcomm.com>
 <20261009181252.2334254-6-aswin.murugan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:06:26 +0530
Message-Id: <179749658690.26825.17887480980527434696.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=744;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=H9vEQpBufyVLvgTdeCZBzH4w7zWRr6Di2mCNf26ICNY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV5/NtXtr0c+t2KZNNMSsyrmipzhG5PVXg0/LjD2sy8
 p4cCNgp2lHKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQATmcjFyLDtuE2Zuvn+ndYL
 ucp+xW1yWsxrkeCXVXR6g9K6S3LJXxQZGXbfvpF/SjeRr8/mpYDP0eZnQXU/2VbWcyaIhm67tme
 dLCsA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Enable reboot-mode functionality for all Qualcomm platforms that define
> reboot-mode device tree nodes. The drivers gracefully handle platforms
> without reboot-mode configuration, making it safe to enable globally.
> 
> Add config options:
>   CONFIG_DM_REBOOT_MODE=y       - Core reboot-mode framework
>   CONFIG_REBOOT_MODE_NVMEM=y    - NVMEM-based storage backend
>   CONFIG_QCOM_SPMI_SDAM=y       - Qualcomm PMIC SDAM/PON access
>   CONFIG_REBOOT_MODE_ENV_UPDATE=y - Auto-update reboot-mode env
> 
> Reviewed-by: Simon Glass <sjg@chromium.org>
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
