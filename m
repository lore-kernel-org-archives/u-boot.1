Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18163606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 20:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YSHRe2Ru
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 579FF4052E;
	Mon, 28 Dec 2026 20:00:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E1TIpRW2k1TV; Mon, 28 Dec 2026 20:00:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5F7344050A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798488026;
	b=l7gY1sidOfPZMGO/kFi4W5d2SD00CzMm1EhrNxD0YXti5926fCYVPDVlN3xL0tQ9Cq4I
	 cPkTJND8QvxXiW8tYEIbksNx6S00KCrXFTTR2mUCb7JngDOLmaKf56HhMJY0kG+Ik33qz
	 ywn0/U/lILVbZFRYxJWSr1pKDGMUbYN1zW9T7O+lZEMsHqnrfXr+RbTPLqqHeMuELMKG8
	 ur4uf68jljRZDBYiK2JrQtBVz05UMdIhUaIVEPv9dqO/3lhXAMrxmSFo5R+3W0togmBfw
	 N5iXuX/MMCTlrd046+JD7CIBpQoGc+UsQeRV9PJ6KtOsqH/4bAro9cTi5mTLo5B2evw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798488026;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ND/jd4b5dBpJ335XzTVGUcK8iMVSDlUJhI2vtc+vfmo=;
	b=igDH5vbXKS4vXIoC5U1aOs2kRTLag+Lk0IejwMajIlCog8dicJutFdFY8p2jWsLR5Mjv
	 BzE6PihskXUiIiuhj7o7LlTg286qqTKwp8HA7d8M/7qKGHEZVuGf0FsXVX80QVoTns0cA
	 G61yROD7QZRd9KB09dWXQysDyg/1dLSuiy3kYYEdzeyznD4KcwU307cfSEvua/IGkAipq
	 Z/VnLQaw2l78oNyF4ZVpzuGzyqOOME0QINJsRiiRm8F7/eO4wb5y8RVIQbnoh85T+wtEa
	 HoPEKkBYFfjnaHigTuGqA3NNmIRceZd3kBX8KogN+HML4S4cwOC38rmXTLHllynYoaA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798488026;
	bh=ND/jd4b5dBpJ335XzTVGUcK8iMVSDlUJhI2vtc+vfmo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YSHRe2Ru+egzyEKZWkwGeVlTv+hepO4GJI/LZ0UNU8aL7RGp5W/328EBRY62BPxWq
	 WvVn7YuUL9jOziIKWcShubyl5y81pMwLj28TevXnRrUtWgPOoUC+mP4PwZ56BHysct
	 Ey3Mu5ippIZKzW/lNnSFI6yfO3+P55FsEOpqYE+0QqxIetWK0wHpBRS9qdV4oATBRJ
	 o10U8qhDYV3O918vOkDtiM+h/BNO8crfIs1RJ6IkNqy57CFddYww/ltpKOeutohdwP
	 igpKjpuz//cs8akPod4APWMVGuyH+/ViyEIta3yaoxb8IgHJfRSo2plfiR/sB5xnzj
	 zDlFm9OFwopuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F7344050A;
	Mon, 28 Dec 2026 20:00:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D26943
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:00:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2340D4010B
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:00:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 76gjGbeZJPHK for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 20:00:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0C304400A2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0C304400A2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:00:20 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.3)
 (envelope-from <daniel@makrotopia.org>) id 1xiGst-000000004b0-1y5z;
 Mon, 28 Dec 2026 19:59:55 +0000
Date: Mon, 28 Dec 2026 19:59:51 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Tom Rini <trini@konsulko.com>, Sam Shih <sam.shih@mediatek.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Alexey Charkov <alchark@flipper.net>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, openwrt-devel@lists.openwrt.org
Subject: Re: [PATCH v2 0/7] bootstd: Add a bootmeth for OpenWrt FIT images
Message-ID: <azK_txDQCreYKdig@makrotopia.org>
References: <cover.1798086514.git.daniel@makrotopia.org>
 <B6437066-48F4-4A14-BA42-91294753D653@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <B6437066-48F4-4A14-BA42-91294753D653@gmx.de>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heinrich,

On Mon, Dec 28, 2026 at 08:48:44PM +0100, Heinrich Schuchardt wrote:
> Am 28. Dezember 2026 19:53:52 MEZ schrieb Daniel Golle <daniel@makrotopia.org>:
> >OpenWrt firmware images are FITs written straight to a partition. The
> >FIT holds the kernel, the devicetree and, for a regular image, the root
> >filesystem as a loadable of type filesystem, which Linux maps from
> >storage as /dev/fit0. So far OpenWrt boots them with board-specific
> >scripts in the environment.
> >
> >This series adds a bootmeth formalizing and enhancing the OpenWrt boot
> >convention. It is also the first user of imagemap, which was designed
> >with this bootmeth in mind. It aims to add the framework and a minimal
> >viable path to boot.
> >
> >It looks at the partitions of block devices, accepts those holding a
> >FIT and boots one through bootm with an imagemap, so that only the FIT
> >metadata and the images U-Boot needs are read. The only thing it
> >changes on the kernel command line is the root device: root=/dev/fit0
> >for a plain filesystem image, root=/dev/dm-0 for one using dm-verity,
> >both with rootwait, and nothing for an image without a filesystem.
> 
> Hello Daniel,
> 
> OpenWRT is a major user of U-Boot and aligning it with upstream U-Boot is welcome. But I see a lack of information in this series.
> 
> The cover-letter should not only mention what is done but also why.
> 
> Could you, please, explain why OpenWRT cannot be booted with an existing boot method and what the benefit of the new boot method will be.

I think much of it has been explained in the RFC series:

https://lore.kernel.org/u-boot/cover.1771275704.git.daniel@makrotopia.org/

especially the section "Background: Why OpenWrt needs its own boot method"
was written to answer exactly this question.

Do you mean that this should become part of the in-tree documentation, or
did you just lack context which the cover-letter should have explained?
