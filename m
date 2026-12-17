Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ACE606A6A8
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Tjt+uL95;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4kwzqS3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 28F5B60B72;
	Thu, 17 Dec 2026 08:36:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rhoSr4I8kMFm; Thu, 17 Dec 2026 08:36:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 763D060B5D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496600;
	b=rFSfVyxz5M9BB4IfWMjn8o61fAJiuI1OmddzLkyHMC3IdQLXIevY8Y4xBAQDdxdGf0ql
	 yoBUYOyL5554/GxRbfiwMX2EyzMPd0WdhXJzhzjQ+Na+v/r6nF5MjV3bZ3EBPMdUgl5CM
	 hELaLhM8N1gUI/BlJ8wC/iuS9v+EAJ1PPV0GnyGUlmzwi1RzhmvREqk5uVYO4/kf3MrUh
	 A7fqBUBdpXzkrydMJVu+7pnTeDffJp/XRG4iBiEROSO6JKlqE2LNDWlsLwUb1RVuL83Oj
	 MU0sbuRmZsk6PIf9KlD0yaNNIysXRPWIPBdNGKU/WUXw8E2NrOSh3cGRYSFAaKRv7dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1EptOuFGtplpaEPsTRbbOeTl5mbcfKiDnDSDcmzkWj8=;
	b=gewGztLY4Nro1JbrPCKeu5q8W7byUq5uq0yFE+dE0WuW8RCZgisTzQ8eWKEwOhlyIoy7
	 cMuYa++QW0GadF6La2rd2Eer48aNZDf3qX6NVO8JMnOxZOXUvyYBah7g7JhQTZklmHhn+
	 EKQ25Oukab5vBnRc9G+7hJ3VsUzAJVEyipmHHRu1Tdl8VPiSoROwxF4vra64WFV2BOudY
	 a8B6CIlsOdppKYZ+XFz5o9dg8oyw9XUd0AzamUCEBhij9qtbtUIdCmlOQV/Ha9ZYf+0w9
	 PSbR2PfUrb0uOiZrV60gcAkpG3UAhQn36R3+/epUOnOvhTjK2YNqecAAJeck0iZLpjg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496600;
	bh=1EptOuFGtplpaEPsTRbbOeTl5mbcfKiDnDSDcmzkWj8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tjt+uL95rTQAAGMrLehIT0RdmBYqfQ03Uyc4IaPjCf3zmeAAEwU+Ls7Kvbux/3kSF
	 +JImQtayumsD4n05oXovm6kVklZQddFqdMq6txOx02+Kf6t8PptRm0NHeDw4RJv0hm
	 EA7/J+cQhipxw+xceYIe2X+I32SuzsV0o6vmLrOjsFfCJ2EL0umd6anbCFNyWmO9OB
	 4JCIN92iyvxMF/dtzHWx25c0aNxbd8pXyZu2dI/+0NCeBEaQC9Og+Xn3ve+dbQr8DI
	 uRiAxSeSlWNmI9f9vMNHLD0jy3ktzyLRZdEpaD8TxxnM8cIMoxYIuto7hqdD7FjzTd
	 E6QQFxdV6c5Rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 763D060B5D;
	Thu, 17 Dec 2026 08:36:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 413321836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 30A9080FAC
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mLgVzY8_pKow for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:36:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A2F080F29
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=k4kwzqS3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9A2F080F29
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9AE6045A9B;
 Thu, 17 Dec 2026 08:36:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634651F00936;
 Thu, 17 Dec 2026 08:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496597;
 bh=1EptOuFGtplpaEPsTRbbOeTl5mbcfKiDnDSDcmzkWj8=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=k4kwzqS3oFJdVg09vI/4LxHiSTiuvquLDs4p5MAsPxwi7XP2FPEjEU5+io7iCt7cr
 BkfVzdHX+IX0/nGjSTYOzxecftJ6iWba4XlB1Jy29RjvAo+vafnRQIA7YXJnXY26p7
 aSysFEgke9sxS6y92l7TK/FYTGRRd7sgmi8HMKaG1mhGnzPmtuIDPKJXjY78D8ZLRj
 +/wC81beI1oye2toPTj7+B0S2fmEbGRasdkwJagiEKMM5Q0gA4lSgdWaq7u10x+cf4
 9zlRuOACdpoRIktHrZc2qwa4RDdhMR3l87Z9PrZQYPE5diMJ6dHW1VD7N1P4SPk4gI
 JxEfJ2DU5k5mw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH RESEND v5 1/7] misc: Add support for bit fields in
 NVMEM cells
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: sjg@chromium.org, trini@konsulko.com, casey.connolly@linaro.org, 
 neil.armstrong@linaro.org, sumit.garg@kernel.org, seanga2@gmail.com, 
 alchark@flipper.net, lucienzx159@gmail.com, daniel@makrotopia.org, 
 michal.simek@amd.com, nathbappai@gmail.com, Michael.Srba@seznam.cz, 
 jbx6244@gmail.com, marcello.bauer@9elements.com, anshuld@ti.com, 
 tan.siewert@9elements.com, james.hilliard1@gmail.com, 
 u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io
In-Reply-To: <20261009181252.2334254-2-aswin.murugan@oss.qualcomm.com>
References: <20261009181252.2334254-1-aswin.murugan@oss.qualcomm.com>
 <20261009181252.2334254-2-aswin.murugan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:06:26 +0530
Message-Id: <179749658690.26825.16966262313782255984.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=888;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=vlp8gjziIhLG8SPg+FJJzICZnd7YLkZ0/SmCkc2YMZI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV5/NGGuvm7ssQ4L0ryaenVMacZ3ued3axZv19F6Xqn
 un5aaEdpSwMYlwMsmKKLKlfv03bJvSvNtTqBA/MHFYmkCEMXJwCMBGz24wMh17dWVSuvXXd8So/
 b4GIg0/zQ0IZlyfFnD3K7tlusUFqOcMfzuur30fV/OHOXVztflfMzv9QZ/Sa5W5TZqVorDZpnnW
 ZDQA=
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> NVMEM cells currently only support byte-level access. Many hardware
> registers pack multiple fields into single bytes, requiring bit-level
> granularity. For example, Qualcomm PMIC PON registers store a 7-bit
> reboot reason field within a single byte, with bit 0 reserved for other
> purposes.
> 
> Add support for the optional 'bits' property in NVMEM cell device tree
> bindings. This property specifies <bit_offset num_bits> to define a bit
> field within the cell's register space.
> 
> Implement bit‑field handling in the driver to max u32 size
> 
> Example device tree usage:
>         reboot-reason@48 {
>                 reg = <0x48 0x01>;
>                 bits = <0x01 0x07>;  /* 7 bits starting at bit 1 */
>         };

Have you pushed any DT bindings update upstream related to this change?

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
