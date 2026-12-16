Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49609606A329
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hEYykCIC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgQWv7d0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2180821F8;
	Wed, 16 Dec 2026 14:56:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oheIn-RL0iXl; Wed, 16 Dec 2026 14:56:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DAE84821F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432985;
	b=TE8P4PgZRjZ/3RLftSEn3+y6QHFVZllEu823X9Cu7mwD27U9NC006kQoYR7XITL+0fIh
	 BesE2xvTawDjMYsCdJbAWI4jH/wZPBSj+i0pCYL1pdIP+BTA9G8ecKD4dlDlT/vyBb8LT
	 JyJQnNN91FZMYoQNhdUL2i9tZBNigQoZ4RMDmPg77fquT+BixK1+qv+eBBVTauP3xevn+
	 IWMdWrONCWD1GsZ8s4wR5BRbP38u8+ZWPXcPv2VVq8c1weWZ4Q+cFOjBV49BVjAZv+1B8
	 +e7BvjWiVP25a3yMx5Yljnul57+KCy4vRXgU0QqNbO3bN1NIVqy4VpepnBQ3udMGPpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bw1X6vmMqTHiSI1VR7ckEt3j0+XCKvqSZc9eAUVK0D0=;
	b=QVKxVGik1S+2n+iQXBy3b/EKl6fJc2o6032uvESGl77TO8c8ZaNXx4I+TwRknlP9uxc7
	 5F7Xy6nwbHdlbBdeU9oaMOd8iIyL11lfBeIVOs6y4CyIEsBfpty8Sv1QTL61ymtFwod2H
	 PPjUlnvcjY3sT+eT3ZAGj0oUR+n53BLWktYNNtRjeZZOLZot/4FMyz/M7WSBMu9clHZta
	 tdh3qP9kQTOY6KxtgFGzWcUB/o2NiIZxyCepS9zjZHI5rBBJmqXvsnwo61TFTcdAFtgiz
	 CQtKloqGGgsw5uyPjf6FqLpGWN2j9b6nQbAKXMfSU6XpdAb8NTKJPMCRETQV1mUcUZg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432985;
	bh=bw1X6vmMqTHiSI1VR7ckEt3j0+XCKvqSZc9eAUVK0D0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hEYykCICqpe5csgjoUHFMQC5OxHjUtYTmTRVrEf5Pd+6Y9mchCZGjGl2encCPcgpY
	 2hrA88ErUIWAhfwdms7BeDmK7nL9NI7mTqCJeNd+1f9Gq59FZaT5N3iN1C1fy39FAo
	 AAXcAmXRNlzYnfPX0zfaFvZkCb2CBmcrRLy5R/+Eyi4ceLVRt63roIJD+0sQyxaE1p
	 QS6sYQz9stI4gCROpdQD4gEAv4bl6jGRyF/QL0VQ3jJbd/nCzZxaRzX9FMJC1Avtws
	 NMUjASUCFPh4X4RMd62rF/kYO3CJVQMOAfHtII+FCt6hI/782JXpqx+qhcyc7tpQQa
	 kQt/w0bD1PNyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DAE84821F0;
	Wed, 16 Dec 2026 14:56:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 985B11BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 89A5440150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bWf3Lwl8cNaV for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:56:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DE755400CB
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=GgQWv7d0
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DE755400CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AEAC145A89;
 Wed, 16 Dec 2026 14:56:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E021F00936;
 Wed, 16 Dec 2026 14:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432981;
 bh=bw1X6vmMqTHiSI1VR7ckEt3j0+XCKvqSZc9eAUVK0D0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=GgQWv7d0LQUgxSQahStnSbfL5MLbwZZ0F3xEQw9jTnHr2jmoWzmrZrlQKTB9T/UXm
 UyMblgS1Gs9Ne0S3MdXgEK7IHCDaqRa+4KPXMb+gzAaRORKYVoybkL5u1o7e4GrRCS
 Ru5GE4oX6VmBOmLOZOgY0z7ie/9DkgrHxsnACTQmydf/NKoF6nQhZ59j/jNrr2pSWk
 c6uAV3XiDVWFZhPD+dllRIe21tRIsFkIychQiQRujeajYqZeZ7ocMXIca7V4/7ailX
 0PkrtWq9HMx3u3M5oN+Wjn+ARWBlyc7xSYtdC4rMTZFwT8lRGpRbnsW3sDlU2wVscr
 pEaCd5B4QnWoA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 2/7] fastboot: block: Add device selection syntax
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>, 
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Julien Masson <jmasson@baylibre.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>, 
 Francois Berder <fberder@outlook.fr>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
In-Reply-To: <20261216-fb_gpt-v6-2-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
 <20261216-fb_gpt-v6-2-d13d53e8806b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:56:11 +0100
Message-Id: <179743297178.2057328.6782460696044115901.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2123;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=Ufn+90jxnjGR2hzbkjLKgR07i2eTjnwaEFpu6qctWjU=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrIqaOW0wU00P8uAR6sc+k6awdewpz7rQsf3VFC
 vEDW2mCdiKJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCayKmjgAKCRAZDR20Zk4Z
 NTiRCACrRa2AMC/ccefgGg+i0A1dVWjDj5Ld9xmkQwbTBJAYlvwcoigI6LrNrhbRZ6BqhP4qBkT
 xATYP0N0HIOJpAlTIuedmpIJYEyl0m6Fe8N9m5PhnFXdIiGVpndy1gW7vSNa4Cz1tZEJFlASEdg
 pxy17an6yQoScGSwaiBYPPGYYYkJrM+oRjTeE9IbPUarrcMbG1Z2BVFnQj/GvKjYcFsQGSS2E9r
 M4fOGlhp+GIlkSSq8o2zriBz7Z4YLjHYAEcidJ19Q0cFSo1PFrrHIWnv53f59PNaQX/TcxLaNMn
 lWOQRg6tnoqKiRqXJQ3Di3Xw3B0DHrB6U+Va9TEg0O7MBX6f
X-Developer-Key: i=mkorpershoek@kernel.org; a=openpgp;
 fpr=8234A35B45C0D26B31C1A2DA570338B018144F28
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

Thank you for the patch.

> The block backend can only look up partitions by name on the device
> set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
> than one device on the configured interface cannot flash or erase
> partitions on the others.
> 
> Do the same as the MMC backend: look up the name on the default
> device first, and if that fails, hand it to
> part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
> to select a partition by name and "<dev>:<partnum>" to select it by
> number, the same syntax used elsewhere in the disk layer. As in the
> MMC backend, allow_whole_dev is set, so "<dev>:0" selects the whole
> device. Since fastboot_block_get_part_info() is shared by flash, erase
> and getvar, all of them accept the new forms.
> 
> part_get_info_by_dev_and_name_or_num() prints "** Bad device
> specification ... **" for any name that is not a device spec, which
> includes every name not found on the default device, such as the
> "<name>_a" probed by "getvar has-slot". Add fastboot_is_dev_spec() to
> fb_common.c and only parse a name as a device spec if it contains '#'
> or ':' or starts with a digit. A device number with a hex letter then
> needs the ':' or '#' form, as in "a:1".
> 
> Example usage:
>   fastboot flash 1#boot boot.img  # partition "boot" on device 1
>   fastboot erase 1:3              # partition 3 on device 1
>   fastboot erase 1.1:0            # all of hardware partition 1 of device 1
>   fastboot flash boot boot.img    # partition "boot" on the default device
> 
> Co-developed-by: David Lechner <dlechner@baylibre.com>
> Signed-off-by: David Lechner <dlechner@baylibre.com>
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

I think we can call fastboot_is_dev_spec() in fb_mmc as well, but that's
out of scope for this patch. I will address this later on.

This looks good to me, so:

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
