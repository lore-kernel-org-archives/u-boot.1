Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AAC606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tPRNoTbE;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=R8bfXtfL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECF1161C5F;
	Fri,  4 Dec 2026 14:31:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t30l2BXi-tMX; Fri,  4 Dec 2026 14:31:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AA59261C46
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394697;
	b=HHJmswobCSeB4uUVblm3hssrf0TImUJmIHDfvvybajzGgqpDdjlTzBNyEMwXRvdjD4Pt
	 lC2EWl/ATiS5/QAL57ulYJs0R7jnAPQZIGkVImNV+7gZZyRi2eDvBn+lo34uMW7V52wL5
	 /RTLShd/7lmeF8R0dvsnAJAqA/KWRiQ6bCOIZs6y22rMK7krhOCiLTYf5EchK8XfdOY3o
	 BLek24HpUiXM+pdr+U7cai3n8togd+HquwmrbSvG2E9fjVO4gIsgFchluExx1ssqZO9Mu
	 qqknJ9e9/z8lRpUPl3InKH7+ZiktcawK0Pn8ZG+9xrjsIZYgVa0YxjUBxVnQX+ANoYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394697;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=MlQmnO4jFHngTHYId6n2LDPC6BeLInrTal1rWqjjQFM=;
	b=YC9GXjktQZ4jiKE5ZqA5wr7k8vfZoX2rpfSvcHDJjMiGEFbqTVAzpmZVr1/9XN1Pq8wJ
	 YMZudqrR9IS68kwMpT8dF17Lq0RcUaeL9Coa3cut9bN/AtzADNSOh+s4xudA95dMfAzBf
	 Nd2GBvrfH9x1Sqt49dtON498xECYOA41bbLraTLjNzPE+7UqyID+2SrVTrHz0gqokQQfo
	 PjwTbD1JJQiIaF45lnL6ys36FGibtAnOEh+QL/W7KXRizKWUc3qz1qFskdp/AUoZo8lb6
	 IznjF1aOPoomGfV63Ig0C5fbpNnD8OjjPNq3pWboIdyFQYZpH2PmMCkQ3NFS3VhOsOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394696;
	bh=MlQmnO4jFHngTHYId6n2LDPC6BeLInrTal1rWqjjQFM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tPRNoTbETjIvUw837n0ReKNR8L986KmUcQkolfeC+IiIDIKBT/ty6FVk7UZplxTfq
	 RdieMI3J7lKLwE81SSrgM4youSVcg7OTvs3Tb+2SbI47Z41QBj3cGZanVY0FpiWM+X
	 6M0g06vmo406AxV38PyVL5XrcNgOJBsCtbp1nJDwhaTQypym5ShN0X/B1MZyueEF2e
	 bP4WJ6PikqlKOjxEyHB7Za6de5BNNpLqNbNGOr/7L3DMnC2kCvFgCkpmGmBFvL+2Xp
	 txnYY4HPM7xuJTvqoTo1piOdnQTu/0Ioll0chxAvwE8EGgpbbTZestBc3f238rbrsF
	 Uuv6h1AC1o6CQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA59261C46;
	Fri,  4 Dec 2026 14:31:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BA905932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AC5C040E5B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WBk23PELdrU0 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 43C0640E04
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=R8bfXtfL
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 43C0640E04
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:29 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso960565f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394688; x=1796999488;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MlQmnO4jFHngTHYId6n2LDPC6BeLInrTal1rWqjjQFM=;
 b=R8bfXtfLH+RoynSz18zxpt4T5Yn3FXku3xjvpoV+UF/CiFCGbz0Lw+iRDW82Ra3Z3x
 tlh9QOy7BO00LgLtr1pUe/R6krPQkI4KRjIg8k9WGolyv5HsMA5OnLM6CVmxZ6OcuOen
 9/aUfnVEWh+pILRlWXP1IK6851iQcvxwpMZV2yRZV8WRr5WptusjKszui8ptRJghMCm3
 zcWPAr2t3g3qhy/gkhIgB/qqrh+NGu/Ib3Ra8V0HWjWYm6aX5RqChMA22TdvXObp40X3
 I0fSO9GKgtct+trVZQ6Jqn0EXkf/FRdYSEY+HFKDFAXqY2euoPXtrFhLAB2BWCsKnpNo
 UWAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394688; x=1796999488;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MlQmnO4jFHngTHYId6n2LDPC6BeLInrTal1rWqjjQFM=;
 b=sK/bw7ZvqwmgPzIL+9rI5dLCG1xYLOCQV7sCJ5D7V8zrTGlxktOfryr4bJk8cwawht
 AtuPIXXcJSYMqtK5JzW8+uhKSVERpJIErfZP48fz2/0ra8PxNWvszTJaHDzXVuu0aYoo
 cPvcROIaqUnHWvVos2MUxTSin3hMFqxEhi2d5LvdfDFziTJ3SiTAsJOUL7cDpYpiEKB9
 ngk6LriLCw4h6YM+8GackvkZYWkUNmjj5OFoEXS6+oIQdz9bd7M3K/0EDVv80OCWeoPX
 iibWVOAHLsrMl609E49UkL0qZr+coDvpztpuodAN6b9XGXquJvOp3YnhXRWBVfo0tjC2
 5dyw==
X-Forwarded-Encrypted: i=1;
 AL+hErHjwKUsF/d1zcl6f+uxs/9h128fj6izI2pxaGhWwEclPg440CuykiKl7TcVFEDfMUrwARdlq3I=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHv1/LBGQK5aJfHp96VmMPYi1G2x4xljxJAPcrqa+NLU1FhfITO
 NipQ4GRhiilfBtiZx/qJzUpLKNlQtCiBd4v0fUQkx1KIPXybBwfCX0cjRlt3ANzwX2A=
X-Gm-Gg: AZFdTZf+62dvZeR2ueA81ORQh1FxnnckeTxIAoc9Kqhsb16s+fljNm+k4pRRzBGpAhl
 5a8sI71PDO3JOFbPy4N/i2mAJgCyu6So9+IrMCB8dOfYO3/d8M+l5LZXEzEzGZz832WOVw75Kv+
 YrJOD12r7b4GHWUx4yLfcZ9IW/I0dDExk6KQVrKTplEIF28KO40oFA3mjxn/dzB+8JziDrW+Xj5
 UCbMiMjqzqL80W1hPXfYDdm3ihonvPxCy+d4i2yAl7y+lXxrp3CULJcNL1yILi/t8ZZsZzSkUXd
 GA/o6+UE+bkRpj6s3NcoigDdoGYPnCgMTuEbc0P4TjQ9P71kSn8AZuSIvPw4VJE2Xnh0kXlv6bQ
 mmFocUcm3fU/OxylOP4S5bx5rRuRaDEtIBIbQQe1bIEBT6qjH2jyCpLOAx7Lovx8nmBKHaLE81m
 0BX1xPKE1Wi90akhk3O1ModqeqbIqbAdy/zfdvqObVUCB9UYZGlnJ6eMR+tLiemhUefFzwlUuOY
 N7VgFzpujhOn6yttHEz6b4RiR1jhi7IfL00cIUzEaMZhdr3rLs+JbhANWvTbhfCRwO2BFcSnjj4
 taqRWNqJjd7lJhzH3HkRRuvb817LSlqyKbqqVpjzqkPlLcctsOk=
X-Received: by 2002:a05:6000:27cb:10b0:4b7:6ea2:472d with SMTP id
 ffacd0b85a97d-4d1e2a1347fmr3287082f8f.7.1796394687463; 
 Fri, 04 Dec 2026 06:31:27 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 04/11] fastboot: refuse boot and flash without a
 complete image
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-4-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-4-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467889.4144025.15193800634100888881.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=2620;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=JFEjo+Y8zgfeb2aF/eS5QCtSzWXUzacDAOtP16SSXdM=;
 b=7iWaAqrk1FkwQsijC5/N7FUoCdHpNS10dv0XdMxAs6yTx0YvGADwri3mY5R5/NiRKomylLvPB
 vA8VxiHZDSpBneTUMz8PDSb24VWt6137tHHSRPWuwFzJqI076Zi5ioS
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,


> If a host sends boot or flash without completing a download, U-Boot
> proper can acknowledge the boot or invoke a flash backend with no
> complete image. A board boot command can also run after an interrupted
> transfer has overwritten the shared download buffer.
> 
> Reject boot and flash without a complete image. Allow a board boot
> command without a download only while no incomplete transfer could
> have overwritten the buffer; retain that state when the transport
> discards a transfer. Validate the requested size and incoming data
> length before accepting bytes. The existing core reset invalidates the
> earlier image when a new download begins.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  drivers/fastboot/fb_command.c | 57 +++++++++++++++++++++---------------
>  test/dm/fastboot.c            | 68 +++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 102 insertions(+), 23 deletions(-)
>
> diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_command.c
> index 6685420fb565..a9d3df554420 100644
> --- a/drivers/fastboot/fb_command.c
> +++ b/drivers/fastboot/fb_command.c
> @@ -28,9 +28,11 @@
>  #define FASTBOOT_DOT_LINE_WIDTH_DEFAULT	74
>  
>  /**
> - * image_size - final fastboot image size
> + * image_size - size of the completed download, or zero if there is none
>   */
>  static u32 image_size;
> +/* Discarding a transfer does not undo writes to the download buffer. */
> +static bool download_incomplete;
>  
>  /**
>   * fastboot_bytes_received - number of bytes received in the current download
> @@ -301,6 +303,15 @@ static void okay(char *cmd_parameter, char *response)
>  	fastboot_okay(NULL, response);
>  }
>  
> +static bool require_download(char *response)
> +{
> +	if (image_size)
> +		return true;
> +
> +	fastboot_fail("No image downloaded", response);
> +	return false;
> +}
> +
>  /**
>   * boot_image() - accept "boot"; the downloaded image is started afterwards
>   *
> @@ -310,6 +321,9 @@ static void __maybe_unused boot_image(char *cmd_parameter, char *response)
>  {
>  	if (flashing_refuse_if_locked(response))
>  		return;
> +	if ((download_incomplete || !env_get("fastboot_bootcmd")) &&
> +	    !require_download(response))
> +		return;

The SPL boot() in the same file does the same check with its own
code and message ("No complete image downloaded"). It could use
require_download() too, so both are aligned.

With that:

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
