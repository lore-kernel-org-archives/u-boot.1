Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E3A606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BHBG/hTG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kuzflgsd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3416640D21;
	Thu, 17 Dec 2026 08:29:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R46LCfxR3nvI; Thu, 17 Dec 2026 08:29:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7F49D40CDB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496171;
	b=cOrbx13rF2Bkc07ngLSwzOgJt6ivike8J8dWDlFSWEHS4vni/Alche22LDNQRVEAiJQW
	 JUJ5fgSwd9aYQWpDZwR7sgkwF8kuf4CotXrPkecFU3IhUpdUPusvfts6bcCEd/3EZTYQj
	 qPzVXvxixsh5fy/8EBNFkitIoX43UeKewpsLCBNme5VJsHVRTKXJhX5QELGzKYGt2wtfK
	 834ybby5pLtXc0kU9vAtvEthYA+peDJmded1amMts555ZrHCEdmFxhizCPCiuhCFapiCv
	 IGuNAr+aAaTBYQhvrUu0tP010mwKa0MUGRUAhI0Il8IUwXhQZV/rcG4jdArc5vA25Hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496171;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=E8hSHTwFm8Kk6/gJf1MMibETn8W6qYMxgpxK9meunbc=;
	b=CLRL85WBD1JZhRktNMa8s1lf+dNepNTWRdPPTZrcmmMwoudDaTfUQvCsCslTzLytwL7l
	 izb/RO9U36kbfqUghYNrm3Yz0/t6BGziftPKt0AYRmaY7qwdmPDYm8n1rMTykWn1v2by9
	 vb6AB2jxzK98ubuw5qCl/kUuHE12dZMEsDDIGW3Nt0KLmvGOZn7tlTvTy/O/lHS7Vyt2l
	 1TWO6awOa07nOJNb9RTh9x28gOkfkEeuxOajCS+J608I2HqHDB0d8CmY0KmaqaXSCdHY1
	 hdQ6Ev4b7YVCktMtTWSaPsr3MqrUaw0J2IbrrwntB2+AcYdklMeDowJqy92TbSLedkQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496171;
	bh=E8hSHTwFm8Kk6/gJf1MMibETn8W6qYMxgpxK9meunbc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BHBG/hTGiSGQhulMs45Vwua3i+UACTm057es0h8Sqgsv2FLdKgaZ3SzAxL+PO8TPz
	 jkl8/dbi0hM+PCgTXIHrHyBF5aPZ8jlj+k7NcgT9WvKU/h3Bmjnp6KV8R62I/cWCj8
	 eR51RGNIS+uMLnaM0xytF7UShuhrMpnYyDFydeEnsKs4krn7K3xAAOa4iO4+pbwjGA
	 Y7sBJD+aW8T8jSptgTHOupRku1kwgt6JDg0tqVV1DBd3HNbe7ajFrpufPyng7B8Ss0
	 mLeRort0TyPfeu40nCfcPsSOu5dwFQL+3rBCe7AGK12gkPb3VOV6wBvUzG5cNpYI93
	 sELUFPt2YZXqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F49D40CDB;
	Thu, 17 Dec 2026 08:29:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 33C0E111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 18DAB4042B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o8euQaNU4Asc for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:29:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 79392400BA
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Kuzflgsd
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 79392400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EE8BC43BC3;
 Thu, 17 Dec 2026 08:29:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115091F00936;
 Thu, 17 Dec 2026 08:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496168;
 bh=E8hSHTwFm8Kk6/gJf1MMibETn8W6qYMxgpxK9meunbc=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=KuzflgsdgacAH7veXp9Fnolqxrxj2SnuMOJ0DFOiZC99AMBlagVu5wdc8k/zJaz9H
 aLON0EfeKrPl1V6DS3cep/GaH0lMMS4+XwQJgdj7m1VVXldj/B7qdX8bc++5BQ955c
 zM4Fu8aXzTt9K7mCQlFX9Xz68TCq3RN+phRB/lshOPTW3HYJAyu1+O0/XL1KA822kl
 MJY6UfEa1/wpZTHOK8CvljeTVLw8FT69/6LNgJgm0cQOda5uDCMe3YIkNQMzpQmflt
 AjKtoDjOgTH89l87txSnlq4jH/MWxJ7leMjhtU1Iy0qAjFu83ZIcTw8BrBkkhjf056
 isTla0ozelaag==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 6/7] configs: add qcom_lemans_snagboot_defconfig
 for Lemans-EVK
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, 
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, 
 Hongyang Zhao <hongyang.zhao@thundersoft.com>, 
 Linus Walleij <linusw@kernel.org>
In-Reply-To: <20261202-snagboot-v12-6-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
 <20261202-snagboot-v12-6-ecff58506766@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:58:44 +0530
Message-Id: <179749612461.26825.7413433479774742292.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=kV5l/lWafh8/XXSzxYFGfEu3h3CEoACElYBkOzH7SzU=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV5zomSDm8FfqRcVWYc9vMo6ucp9Td9rjGctozXPWP5
 263h48Xd5SyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEqloZGU7y36i5k28uYMau
 +ZTHdvmKhDdZP75///Jk54b2RsFYTmNGhhNfnsxvE/wvkBGxsTjhUUDsBW7BrNPLdqd//nT0iff
 nc+wA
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add defconfig for booting U-Boot in Snagboot mode on Lemans-EVK. In
> this mode, XBL loads U-Boot and directly jumps to it. U-Boot then
> enters fastboot over USB for device provisioning.
> 
> Create a reusable config fragment at configs/qcom-snagboot.config
> with common snagboot settings. Platform-specific defconfigs should
> include this fragment along with their own settings.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/configs/qcom-snagboot.config b/configs/qcom-snagboot.config
> new file mode 100644
> index 00000000000..68efb599738
> --- /dev/null
> +++ b/configs/qcom-snagboot.config
> @@ -0,0 +1,27 @@
> +CONFIG_QCOM_SNAGBOOT_MODE=y

Please rather place this fragment in board/qualcomm/ alongside the other Qualcomm config
fragments (tfa-optee.config, exit-gunyah.config etc.).

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
