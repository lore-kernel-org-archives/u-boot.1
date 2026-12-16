Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595D3606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LyJ1KDIR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFfdhspO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AEA840EA5;
	Wed, 16 Dec 2026 12:01:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xqQQ6Iz671aj; Wed, 16 Dec 2026 12:01:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7F05340F36
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797422489;
	b=VI2xufxOTbofJA2mex7uGNTlJQ8A/tqPFSEdCSLzzUahYU85h7X33wGPDfVXB1uPdkLx
	 0QajI+qa9n1UrkSMJTDrHPEw1I5IX8r67q79MSwzBdC6tSsTjeP9qI/tFeihcgRfdy2k5
	 +xaxIGhsi6eY7bnSZNgf843wBEs+fweXF+H6gCx5HW0/V24Qs95ujtbAbkelaZmj++30Z
	 KQEul0eVrR93Z+ueEeYqYX4YqAkKqJuykVhQ9Vb/r962JbIc9m+pX7R6ZYpiYnLg8ipy2
	 G7RPDfEXsZMDWDeSFUUHwiCmUzgCK14rDl67czNzjcH9CGbnY1P7VSnQeZC2hT0yz5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797422489;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5y7/YLsUrAmPQnN4bXQsVjSB5gf1ryoyghSk7yA62ZI=;
	b=tLEvZWj3AQIVRnNO502RyCn4gOU1tVaHaN62JW8QtNHUqF7lgOzF0EktzNlIrq94YvGj
	 pQkxFATQn8ucEUr/b9kpHQtzww7H7aBdoVmjaLecCmS4r+DKf9uL08puJxVw17JB9oWCt
	 IvRnWo6QAhXGbebHD2vLnUFi1K+N37Xf0yxtPuBi78HLiR5CsXBLiGuzyZWx3dY+1ir6F
	 BTS7dmOf0JGTlJtAO7ZY+rzeq/HaY6ADfw8NKA4KlfKEhJObo7qNiHoA8N9v1tFp55mFJ
	 LFK1gHw8RK1O9qvf2qwpCITiHvLF9gjxv77Hegv+xIcOinw9u3/a2h1EyYK4XyIzfLA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797422489;
	bh=5y7/YLsUrAmPQnN4bXQsVjSB5gf1ryoyghSk7yA62ZI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LyJ1KDIRmE0fsWIj7rkH/TMwElHIrFrda7sAL4Tpn/THJRLc94jBygZRkysLIuuyg
	 DZICgdH0smOHMJvygl/HnSRtNKWdy/M77Gy0+Wn2QbGdqUnlbYq7tOTNUKdhKApOi+
	 TYOdMOEEhg5sUnjcfn/Wjsi/5URAScO6Z5g45rfzrvD8/6kSfkWl4Pnoy29Kiksqaa
	 B8Q0Zo543DOvB2Zy7BbZR/vSr6k3LffjnYVVS1ZwnWYCgr4jqVtozi8SvT55vc6IVL
	 Sub/yV+HyuVBeDWhHsSYVNft3pePCELdvZba4bwjmx3dtKn+XYu3xX1kO2U9+xQbCv
	 Co6SbBvx/X0jA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F05340F36;
	Wed, 16 Dec 2026 12:01:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 708DD372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:01:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 62702821C8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:01:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9BcyHcMYtj3P for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:01:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ADFD6821BD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=lFfdhspO
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ADFD6821BD
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:01:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B9FFA61F1F;
 Wed, 16 Dec 2026 12:01:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630C71F00936;
 Wed, 16 Dec 2026 12:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797422485;
 bh=5y7/YLsUrAmPQnN4bXQsVjSB5gf1ryoyghSk7yA62ZI=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=lFfdhspO8X0PZDdEL7kA3Dr0X/PDLWXkv8Zzm5u+R4KDLHhQRG8yvQt4b4tlL/M73
 lOTMgCMHK2cKsimHrx+QKhnzpZiCmCSp4To4j3FqUUCMc4Jl7S24bDtmsx7ucZRcUn
 U+W5md1RHJfxB73LAB6l2DyUrSH337BMe2wHA2CJZZbxIR1ZtLxcSKjNXzlDpnDl66
 6cYV+QuN6z3dJO2qkLWTwzEzzmtZmkp6IAoxwo84G2uPlQ3rfeBY7f965PkVZy3X6i
 jeiqkF1VxOy3GzMuQYcYWePlr0xJWv9Jh4jEUwwZ74V1bGpg61T6WmfIwPPHTP9q8b
 ZsyCYs+WX2EFQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] configs: qcom: enable PCA953X GPIO expander driver
 on Lemans and Monaco
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Simon Glass <sjg@chromium.org>, Francois Berder <fberder@outlook.fr>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <20261116-pca953x-tca9538-v1-2-1cc09ccffcf7@oss.qualcomm.com>
References: <20261116-pca953x-tca9538-v1-0-1cc09ccffcf7@oss.qualcomm.com>
 <20261116-pca953x-tca9538-v1-2-1cc09ccffcf7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:31:19 +0530
Message-Id: <179742247976.2855751.5763391583867697889.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1305;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=uuxpgoHW5M1wDkN0eICadRxHx5ryp7TzYgQh0GC7CWg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVaidOvh67rGCxq2nElp7dFVzbtovdqRfLkf2nc8qR4
 6k8a9a2jlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZhIfzHD/6os/W7lBa/CjZse
 23L5P4v5Mbuk5ul97/8pJpMZRDlvszH8rywOZzl8/XTF42+uG6zSix6nsCp5Xd5U1vlHYcbuUBs
 XdgA=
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-16 17:09 +0530, Balaji Selvanathan wrote:
> The Lemans and Monaco EVK device trees describe several TCA9538
> GPIO expanders on the I2C buses. So, enable the driver in
> qcom_lemans_defconfig.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
>  configs/qcom_lemans_defconfig | 1 +
>  configs/qcom_monaco_defconfig | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/configs/qcom_lemans_defconfig b/configs/qcom_lemans_defconfig
> index 422b3e98b1d..5e848c67028 100644
> --- a/configs/qcom_lemans_defconfig
> +++ b/configs/qcom_lemans_defconfig
> @@ -17,3 +17,4 @@ CONFIG_ENV_SCSI_PART_UUID="71cb9cd0-acf1-b6cb-ad91-be9572fe11a9"
>  # CONFIG_ENV_IS_NOWHERE is not set
>  
>  CONFIG_WATCHDOG_AUTOSTART=y
> +CONFIG_DM_PCA953X=y
> diff --git a/configs/qcom_monaco_defconfig b/configs/qcom_monaco_defconfig
> index 80d70ca2858..f42ceb8876d 100644
> --- a/configs/qcom_monaco_defconfig
> +++ b/configs/qcom_monaco_defconfig
> @@ -21,3 +21,4 @@ CONFIG_QCOM_GENERATE_MBN=y
>  CONFIG_DEFAULT_DEVICE_TREE="qcom/monaco-evk"
>  CONFIG_PINCTRL_QCOM_QCS8300=y
>  CONFIG_INTERCONNECT_QCOM_QCS8300=y
> +CONFIG_DM_PCA953X=y

Any reason to not add this config option to qcom_defconfig instead?

-Sumit

> 
> -- 
> 2.34.1
> 
> 
> 


