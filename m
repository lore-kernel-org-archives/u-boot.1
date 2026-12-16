Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78085606A33B
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mNzY1fgi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyD8Jjov
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3666B82172;
	Wed, 16 Dec 2026 15:32:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CvmkgEg7Zf-G; Wed, 16 Dec 2026 15:32:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2958482150
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797435150;
	b=YOYaGfHd9IVSUolpX+ZbmzNg8PMKdRgVZkxlGQPj+Hiv6WN6UwUdNm9vpSGT2XO7nqg2
	 QGSS5OJY39KzDOf6tJoK8hXpzmTwKMfF5zi8Eo0vpqo3v1xEfLBXMMoM6KR2J1O28zqq0
	 ss4OgJWmdPl/o7oGUhUhsKlj2z3xPzeBloVcoFSVjokVTnP8XM5EerVbKmVobu8PetGnO
	 ltz0Al7o9embEmtVOhg00EnMWDfHSAjZxO8w2P4CPp8lyFuwtfQiD7GIm+yOQG5Gwzmra
	 5g20wfLrXyp2wPixW+WiHTvCdwfRIOUosDy2hr+ngzYHCu8Z6oyTvBbF6sdzTbKN9Eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797435150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J7lCyHbDE8fYfsnbQ4Gw9nbQhyIE6rFrEeGYErXuiYg=;
	b=T+etuP9F3/hZhmaxowtWgqNgTy3Ff4u9R5VSlZnGB6J2HqlV2B8KvvNaLChDpwx0CRK4
	 3ce1PJhvlfxtKtPpAflnpDY2li/8JHFhaQJpnMW29+YLSiHMwxswkgXsjevqen0HKKJZL
	 iUTr6HjB4xUx+ot1kpHoAKizLPztNuXBEe/oF0ddlj3Obx+QKSSak+7k/upFCH9SayxmM
	 kTfRWcOIvjLOC8uXPs00ZNdPg/dGxwyzMvrAIcqRAX5t0LtFlAdXanZ4EXLFW0/H/+fZY
	 xQaWyEmKqHy8J2Bo6D9hYTEmlc4nB6rMotjFKkMkkNxgByGTCKp5zm8t0xVpUyjd65g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyD8Jjov;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797435150;
	bh=J7lCyHbDE8fYfsnbQ4Gw9nbQhyIE6rFrEeGYErXuiYg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mNzY1fgiEQIagJnqn5+p/Z1iA4aTtScwq/6V0PohOi1CmQ1mVFdwlac7/+uLn6Gck
	 mau8EeBqIOKA7SyghzbbuP4P+bFHV5wTDHbR29hloc5lOnRaU5av+QT8glkFmDMdA1
	 +bDIF/fTj0NZ5K1hLTrps/j23JO6HyF8qhQDUQAr/VmqY4cKrwGvJqJu0EKl6bUTb5
	 H4utHrKZYGw0us1ISF5VyosoPsQOeFooSLLB17d7Fj5Vpjs4/Ulaj7iPYDszrHQlQa
	 +41LhKmkVRZgqUd/+AMYAUQiBy2dPcSGTMrxG2YK+kVGYP9Z3PhZ8SceAe+drr26dR
	 He7KVVBo9ET8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2958482150;
	Wed, 16 Dec 2026 15:32:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BE8B25C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:32:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 221418214D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:32:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6SleifnDyYg9 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:32:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 194CC82150
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gyD8Jjov
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 194CC82150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:32:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9B95462930;
 Wed, 16 Dec 2026 15:32:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2FC01F00936;
 Wed, 16 Dec 2026 15:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797435144;
 bh=J7lCyHbDE8fYfsnbQ4Gw9nbQhyIE6rFrEeGYErXuiYg=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=gyD8JjovbS0ImpkXTtt7COSnP2l5+xbbRx+3cb3dgBgZhubKITjdjVuRTpIpTvRP0
 Si9UeX2heaVcoC+j5SArWjB33Zou3JPEb1iqlPsfQgF/t8UBfMdAuc1VEXviSu4aTi
 vOpQ4QmG0MxDWjx2yYA9MmRM1O/pzUIcg+2Qa3+dNxi6c5lzCDC6liuhhidqD4/P/q
 slUni4lro+GfzFz8CYjBt0CgXx1bPi8vVyKkuC1x5bKGnKzQnhKI3yK6LGVJFXFZgB
 N/tasA4YZTaoRa9PQPd6dOSedCnlcinm21f5gLwvvP0PnbYt6DtO3levfFNL4uPFIc
 C85TDp5OEMgJQ==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>,
 u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Sean Anderson <sean.anderson@linux.dev>,
 Casey Connolly <casey.connolly@linaro.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Antony Kurniawan Soemardi
 <linux@smankusors.com>, Petr Pavlata <petr@acrux.cz>, David Heidelberg
 <david@ixit.cz>, Petr Hodina <petr.hodina@protonmail.com>, Lukasz Majewski
 <lukma@nabladev.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, Michael Srba
 <Michael.Srba@seznam.cz>, Lukasz Majewski <lukma@nabladev.com>
Subject: Re: [PATCH v2 0/2] dfu: expand env references in dfu_alt_info;
 export kernel_addr_r_size
In-Reply-To: <20261215-b4-dfu-alt-info-env-expand-v2-0-c3dd6447f5cd@protonmail.com>
References: <20261215-b4-dfu-alt-info-env-expand-v2-0-c3dd6447f5cd@protonmail.com>
Date: Wed, 16 Dec 2026 16:32:21 +0100
Message-ID: <xhkdbh5gdmebe.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Petr,

Thank you for the series.

On Tue, Dec 15, 2026 at 00:31, Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org> wrote:

> dfu_alt_info is read via env_get() which doesn't expand ${var}
> references the way hush does on a command line so a board had to
> hardcode the address and size of a buffer it wanted a DFU alt to point at.
> This adds the expansion in drivers/dfu/dfu.c and exports kernel_addr_r_size
> on Snapdragon next to kernel_addr_r.
>
> The expansion goes into a 1K buffer the size boards already use for
> dfu_alt_info and fails with -ENOSPC instead of truncating.
>
> Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
> ---
> Changes in v2:
> - Use a fixed 1K buffer as the boards do for dfu_alt_info instead of
>   guessing the size and check the result of the expansion
> - Add KERNEL_ADDR_SIZE for kernel_addr_r_size as for KERNEL_COMP_SIZE
> - Link to v1: https://patch.msgid.link/20261004-b4-dfu-alt-info-env-expand-v1-0-700eb0e54b61@protonmail.com
>
> To: u-boot@lists.u-boot-project.org
> To: Sumit Garg <sumit.garg@kernel.org>
> To: u-boot-qcom@groups.io
> Cc: Lukasz Majewski <lukma@nabladev.com>
> Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Petr Hodina <petr.hodina@protonmail.com>
> Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> Cc: Casey Connolly <casey.connolly@linaro.org>
> Cc: Neil Armstrong <neil.armstrong@linaro.org>
> Cc: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> Cc: Michael Srba <Michael.Srba@seznam.cz>

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

Casey, since this is assigned to you on patchwork, I'll let you pick up
the dfu patch as well.

Please let me know if you prefer if I take it instead.

Thanks
Mattijs

>
> ---
> Petr Hodina (2):
>       dfu: expand ${...} env references in dfu_alt_info before parsing
>       arm: snapdragon: export kernel_addr_r_size
>
>  arch/arm/mach-snapdragon/board.c |  4 +++-
>  drivers/dfu/dfu.c                | 17 ++++++++++++++++-
>  2 files changed, 19 insertions(+), 2 deletions(-)
> ---
> base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
> change-id: 20261004-b4-dfu-alt-info-env-expand-8657a233c5f8
>
> Best regards,
> --  
> Petr Hodina <petr.hodina@protonmail.com>
