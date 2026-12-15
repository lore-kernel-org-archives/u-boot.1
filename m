Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577C3606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rIGjAP57;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/UPaHN9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2318860C1E;
	Tue, 15 Dec 2026 16:26:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ii5I4SsFKmmc; Tue, 15 Dec 2026 16:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2C0AD60C14
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797351991;
	b=MRmAxjaOofF53N8B2Lr9nw2nOv801W1xszCB82uw8EVP54kRLFxrSTPY6FLCqpkq8wSA
	 jlCvfxP5qifc6GEqp72v9X8MhwK7cg1Izec76oMa9l6neCcOgz5FlK/pYu6oL7/HEW80W
	 Adg3dAP8RY7Cv13vYXaD6/CL/W4uK5pFT7z+Zm1MbNvDQbeGZPDz6wGiGEP2pS/Qq8Fri
	 Onj9sIPG8kxOQmFRWwfNKLddKzH5XLo5qx0t7lyYJi+TW1DyDqk+qTXvYCIxVIDPWKwAc
	 zLTaBjj4dcqyJn7O3Mqv7rJP8K0Tn7ymz3e2tnC2Z11qY8pb9J7Eq5pDn5o8wZpHwbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797351991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hnTIbQPlZZsOG6umeFXkaCv4d74P/+rMVV8MAY3Z05U=;
	b=gWmUE7010CW3M/JBAuVm9F1tPvT9QDlJ1QOt0jjzTLRoo0g/ecymL0Auf6gBp6r97eD4
	 iCbmqKQZSmxtRXh2RBDwf8LiSPXAYceXSfIbN976F/Hd8HOLVPHSThDc7SQwrjRC7u6PB
	 3UVQrzbEz1McszyAHuHgxIdNu3Vh+2lLA2mW9cu4r+aLj+TONXK1ac2kxBIY+7PPEXUL4
	 5USFneApElSKxT+yMdiHf8faACFqlyxOikc8BPzU26uPZQMVykD3YY0vtJuRfnXQmFXqX
	 XsBZTsfWftzfcgSkI/PoGh8Cv2+8qhVDOxvFF9WFKTETLT257BMZZRbXtrCPSrS+5aQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797351991;
	bh=hnTIbQPlZZsOG6umeFXkaCv4d74P/+rMVV8MAY3Z05U=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rIGjAP57zLs6BMpxcIlg8epHqoLUPSI25gcS95+jzqp5Sb/i9+HXLkO5F/6X/hvrm
	 12JKt2LtR8emscF2QhRS9n+zVqriLOLIbb74+893UBmO+9Iy1duGidj3QLVN6Q6xWI
	 T+x8+mfmrCuEu1N2rbDaGexe9WVlk61Dr+XxpGOOmip8IoBpfE7jOEnj4AxguSO/Fe
	 iZ2Sg+8FYkFUpObOWKmaJJ5SggEA8R9gqXhTSAMJugiN5DJT88bEYl7FVSTcJi5L1Q
	 l5tF/j+8po0w3m1xZushuhyiYpExOYriI8Mih9qjeHbf706t7mpiz1ZuDor/K+LZWk
	 0j2qMJaqW0+JA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2C0AD60C14;
	Tue, 15 Dec 2026 16:26:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 97641364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:26:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D4ED40D99
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:26:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KUkK8QKgcHQx for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:26:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 943B740D91
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=E/UPaHN9
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 943B740D91
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:26:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5ABDA4193F;
 Tue, 15 Dec 2026 16:26:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59951F01564;
 Tue, 15 Dec 2026 16:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797351987;
 bh=hnTIbQPlZZsOG6umeFXkaCv4d74P/+rMVV8MAY3Z05U=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=E/UPaHN9NUSTbJE7gJk4YJkG4HWPSefzKP32hQhMsHFU0gfavsY1k+RKaPSU/diIX
 +eY22vRMgNhM0AsfMH5OJIVXRzvoBKIdYLowUAT7GiqgSlNWVkXLln8R2ixWF6lHas
 ReBuq5DCQMCh8qO5RSMMoDhUiH9kMeJqkbY39z7C7vhA+1GxmrgnvKnP/m2VesNyhD
 b27YfH+n8urC8dVF3Yg3ikEVEZaA2D4lGjb9dACK8o3a+cnPxodqNIzf+omOzDm1Ow
 3nrs5h1aBhrTei3YaXR7T1AWNAsP0+RWE4UEI41c2Jl3YDS8ZCXbvbtSKvInIGYXZl
 ixcIQRL92q/qQ==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, Guillaume La
 Roque <glaroque@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org, Tanmay Kathpalia
 <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Julien Masson
 <jmasson@baylibre.com>, Quentin Schulz <quentin.schulz@cherry.de>, Igor
 Opaniuk <igor.opaniuk@oss.qualcomm.com>, Simon Glass <sjg@chromium.org>,
 Sam Day <me@samcday.com>, Balaji Selvanathan
 <balaji.selvanathan@oss.qualcomm.com>, Francois Berder
 <fberder@outlook.fr>, Vitor Sato Eschholz <vsatoes@baylibre.com>, David
 Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
Subject: Re: [PATCH v5 1/7] fastboot: block: Fix NULL check on blk_get_dev()
 result
In-Reply-To: <20261215-fb_gpt-v5-1-7af8fddc07e4@oss.qualcomm.com>
References: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
 <20261215-fb_gpt-v5-1-7af8fddc07e4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:26:25 +0100
Message-ID: <xhkdby09qmrwu.fsf@mkorpers-koolstof.csb>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

Thank you for the patch.

On Tue, Dec 15, 2026 at 15:17, Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com> wrote:

> fastboot_block_get_part_info() stores the result of blk_get_dev() in
> *dev_desc but then tests dev_desc, which is the caller's pointer and
> never NULL. If the configured device does not exist, the error is
> missed and part_get_info_by_name() is called with a NULL descriptor.
>
> Test *dev_desc instead.
>
> Fixes: 4bf92b541af6 ("fastboot: blk: introduce fastboot block flashing support")
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

I already reviewed v3, but the trailer was not applied:
https://lore.kernel.org/all/179689627552.91736.807913961341694651.b4-review@b4/

Adding it back to make sure it gets tracked:

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>


> ---
> Changes in v3:
> - New patch, split out of the device selection patch
> ---
>  drivers/fastboot/fb_block.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
> index 68593244ab9..16b94b8a0b2 100644
> --- a/drivers/fastboot/fb_block.c
> +++ b/drivers/fastboot/fb_block.c
> @@ -147,7 +147,7 @@ int fastboot_block_get_part_info(const char *part_name,
>  	}
>  
>  	*dev_desc = blk_get_dev(interface, device);
> -	if (!dev_desc) {
> +	if (!*dev_desc) {
>  		fastboot_fail("no such device", response);
>  		return -ENODEV;
>  	}
>
> -- 
> 2.34.1
