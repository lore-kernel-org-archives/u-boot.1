Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DFC606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KNuxKxSG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PY+NI7Wd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9664E60E91;
	Thu, 17 Dec 2026 07:57:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MwwF_HyoiDzF; Thu, 17 Dec 2026 07:57:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF48B60E93
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494232;
	b=abWRQJ+AQarPPm9ARiJX/BnuHOqdZqX5k3lrfkTZ724nbAIPUi4lNUdsB5OrQ2+gz1Xw
	 JG1rU7wVqW7uQKpq00kjAfVu8G5ctxUr5rEw6uKL3irWsY0s5Twc8LZ1zuz81nGR3sE4T
	 mpUDB9OqCYC/6pcCvxQ0QTsYMn1O5URhdDiVayXlWTcwFw0+FsMj2VitmqkL3ETDg12kg
	 zMhxvG/M3pzyT+qMJ9rtN1Xt3uQTTEyuda9HBLToYAQoZ+wP+I4oQyOcofplkxVcgixMd
	 GW/v4Jrf5G4tEIPLt3yOZwXpgErYPnuwida4xTat6zy1d88m6ZIA+Wc71CugT6satKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+hmWDZsLbGDof160jtbc9EpxUIl3y6fFZCOjtCRCOWE=;
	b=qO53QpHkTqBTYmL1h8L5qN+zBgIK5kjkwPKTo/9wDgTxg8HU1TNP6hXmoGR3qbYVGW8V
	 ePvVrZL0kd7Oz2hHYndDEugtG2OwegWwoGOZDTE/IyBUylvf6+mefk/KOPZE75CjuDizJ
	 5GY5faR9koSZlb1idxxiEAazE91RWzCuJTtmhPMX1U3BhwB3ACMKKemdGAOCTVKvCl+pd
	 fN+eWYbOcShgrR9Wtd7NK1G8nIED3Lz/X+Df46DuM48tseosUxYAOe8OrcgwUuLRBc409
	 Sd2QQ3I/4+6n/pL6N3kI+F0hovV1b4ZTUDTcBKfXxKX08A2sO3AU1TWiB90+o3aInUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494232;
	bh=+hmWDZsLbGDof160jtbc9EpxUIl3y6fFZCOjtCRCOWE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KNuxKxSGQBfmoL/IXDvI5rVkV2rIF/S/we0UFloXaHYdlXWfrpvbjDl4PUMvaAZAZ
	 nIScUNPHP58fD5Yr+coiO7yvQJY1iNuCXVW+GDPD63I9HcQpn+T52dQHhL2AG35qAL
	 bfWrBrAU7NcPvkiv1N7Qy0ySBO6vGv4pU/qnVbXh1i3rwrVCeJYi/BfTrVo0LHXyAp
	 1wWgiHDarKnsV4+tVckKKYcBZi2ONMeZVCaNNlrlo0OTbKZTODH+A29spzZIY80J5o
	 MvuGiVJi+OKnAsr4FKtfD1RefZfy4nNwzK6nHIuHm2Tq3MmPNUbuB+ZKu22R+SEddY
	 cepCsxpRIKDqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF48B60E93;
	Thu, 17 Dec 2026 07:57:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 334E9E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:57:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 198DF40E04
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:57:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 94i_oD7f935m for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:57:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6542B40DFA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=PY+NI7Wd
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6542B40DFA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:57:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 12E2060CE2;
 Thu, 17 Dec 2026 07:57:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD5F1F00936;
 Thu, 17 Dec 2026 07:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494227;
 bh=+hmWDZsLbGDof160jtbc9EpxUIl3y6fFZCOjtCRCOWE=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=PY+NI7WdZDqoMfywSrEzFZLLjv9VCBPpIsEAaTkw0Je3gKaDkanihHorr657390IV
 I+jmOYtx6YKYr97wjFL0jElsI+vOVDnQWJ2OfNr2Art/PqT9xVW6t3RZHOFAdDwGSf
 p62xbRogk+d8SFkJXh6gRGsWArD1QzSxuTYlxXFbnOzasZ8r6q3o544zNSeNN+QauE
 rDmZmYNnFl/Vh0PGWdNhZ48O5LnG8bBWJtIjwmoOE+Ubf2K5p1Lm6F4PiE5dEtUKt3
 M7os0Fkf/NnuRg9o22pzblY++yi2G+cOpECBmgwNUl+78zGyKTs3urrb4jSpeCo4jV
 /64rBNM7u+qDA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/2] doc: usage: add EFI Secure Boot guide
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: trini@konsulko.com, casey.connolly@linaro.org, 
 neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 hongyang.zhao@thundersoft.com, sjg@chromium.org, visitorckw@gmail.com, 
 u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io
In-Reply-To: <20261116062941.2829602-3-aswin.murugan@oss.qualcomm.com>
References: <20261116062941.2829602-1-aswin.murugan@oss.qualcomm.com>
 <20261116062941.2829602-3-aswin.murugan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:26:52 +0530
Message-Id: <179749421208.26825.15956341144260320473.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1388;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=KgaKFbEzso+36rchvV9evLgua+/RQEXcoEjzULJjE18=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp57pVztw7Ofx409lGkO+PViqwGO+jWOX1Hn7W0v6l
 WddeHlyQUcpC4MYF4OsmCJL6tdv07YJ/asNtTrBAzOHlQlkCAMXpwBMpISJ4Z8hb1nslSCeA7OF
 dfcZ/7+WH+21+fLLC3s7wuyqJi5orV/H8D9iDVvba5uD9ed/fZ3vPFOa3VVY6vtfA+2il81rIrX
 ifvAAAA==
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add doc/usage/efi_secureboot.rst describing how to enable and use
> UEFI Secure Boot in U-Boot.
> 
> Link the new document from doc/usage/index.rst, and add a "See also"
> pointer from doc/board/qualcomm/index.rst so Qualcomm-board readers
> can still discover it easily.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> diff --git a/doc/board/qualcomm/index.rst b/doc/board/qualcomm/index.rst
> index 56b8d894c2a..092084f4c69 100644
> --- a/doc/board/qualcomm/index.rst
> +++ b/doc/board/qualcomm/index.rst
> @@ -17,3 +17,9 @@ Qualcomm
>     rdp
>     signing
>     spl
> +
> +See also
> +--------
> +
> +For enabling and using UEFI Secure Boot, see the :doc:`../../usage/efi_secureboot`
> +guide.
> diff --git a/doc/usage/efi_secureboot.rst b/doc/usage/efi_secureboot.rst
> new file mode 100644
> index 00000000000..f7e96f2527c
> --- /dev/null
> +++ b/doc/usage/efi_secureboot.rst
> @@ -0,0 +1,174 @@
> +.. SPDX-License-Identifier: GPL-2.0-only
> +
> +EFI Secure Boot

doc/develop/uefi/uefi.rst already documents configuring UEFI secure boot including the
key generation steps. Rather than adding a separate guide, can you extend that with the
variable preseeding method?

Also, the EFI maintainers aren't Cc'd on this series, please use scripts/get_maintainer.pl.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
