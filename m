Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF56A606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 08:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hZ9nmO1G;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oa0kcMqG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9DF3340AA3;
	Thu,  3 Dec 2026 08:17:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Huum3JpZa4H; Thu,  3 Dec 2026 08:17:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F38540A8D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796285854;
	b=I+gvlSKfkLhlTLLu+XfuaCRzZ5AmyWmgw7EHOrIxWnVOuPVDf8WmgC3xEIdP1IuQtMIH
	 t9bxldeVugvVTATj/VlFEBF5Atj8x4/1V/Q6sffEGQA32ymzfrfz3CiX+9cAxzeXPJGDY
	 XWAahfKD1UigZpSyEcjj6A9jOkb357NL0a0Ri8NpeNHqpz4AbhmipyPhaIK/Mhpa1UQhE
	 0HbcU3p+4I7QaAWy8W2w9JYE8wOaSp5AGZOEpEGnTuwTD1JNlSUKZbEgyFSq/R3FJyBv/
	 f7yKG7bHBV1t39N5wTd0ip4Gao2RQa/1EhBTSMaSP99IUUjh119ulIxi08KPAjqjJsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796285854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Reply-To:Errors-To;
	bh=DuyYZhj0KGsqCFHx6Hox2q0zg6P468QWLEsbVH7LOKU=;
	b=O+uUWNprZviUZ1b9sDeFwB0pyjFRLKzE7v9AKHmlEaUq+NgHBgn8e+J2tPcnWwYWy8ql
	 0J49RzL4dNCe4w3twbLmRGKzEzj8mi65TkHBxmW+TlT8OBgiv5qlYt3q8H/MpK5B88Eru
	 n+jIuFayUFQvJhFXmFQCqfqraSUzX7AJlomt2eomZWrVomiZn2gVb6CASw9c7JegBT3ti
	 JtBnDEWImveGwAJ1K/GCepwE8FV9S3JLgaE7vBzXLwUYB6P5i5/mrUD7zQE3jK//J9oJP
	 SMtAiAbt0S97nwWRL50YFFOFziL05949+w9y9o6H+N2UZLAH8RlBSSSQMtb4GA2piwg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796285854;
	bh=DuyYZhj0KGsqCFHx6Hox2q0zg6P468QWLEsbVH7LOKU=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=hZ9nmO1GeXOzpCVj8Z+jWkyxgm/1DoGctXmTIRgM8wCbRA/7WExolpW4orzugvZaA
	 KgZp3tDrxH86xgocn1gnYtIT+v2K/NRD4mGh6JxsM/xGEJILMpU479kcMTW7bwle9u
	 NQJjFjvhsZQe2U0h33wx2X68vyNuqEQKW9eM+pdsI3eIDK56qCsnHVsGA7Gvo3onCD
	 jQ7QzdfQ3+MrDuedzn/qqp4Fx3EeYo0klIwT736Jf7rGy4i02uWOrw69mrB/2huDuY
	 3BwB2VcrISnQYiBlBimHKVNNh5hNh7Fw8fQO/FAh1PFPfhk3hepZFrZGiLc0Jp5FcC
	 qmshMJF/8MDRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F38540A8D;
	Thu,  3 Dec 2026 08:17:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BDAA40D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:17:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5DCB861667
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:17:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f40hjLHVW2DS for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 08:17:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B07F61101
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=oa0kcMqG
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9B07F61101
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:17:30 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-491846221ffso12207193f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 00:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796285848; x=1796890648;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DuyYZhj0KGsqCFHx6Hox2q0zg6P468QWLEsbVH7LOKU=;
 b=oa0kcMqG25DdHUEnyFHklB0LfbqY26FAFu7Ui2VVhGjodQ1+LVBQwPnF0FON2jJhpq
 ROGXrKs3RaVWN2aYej2zK4zaRlnQKfiuTrYQIrFh62aaKuNEMYL5dTqynQuBwHuEQcPb
 haAqdloGOct6XdNhfUxOL1SrAqd3agp+XQ+C78THut06fNxABjTx7LR7N5e1Qr+SMBw5
 33uUsCLkBT3i8L010JoxP24EhI4MxGfMnrSqCHaRYdEHhRejfmvl57KPVOnDzJi8UkUF
 pfKe+znPEIQTKbz+2a7PUZEynF5zWvFobZlkZ1UiLPxrESqaNhAQoYlc7CE4taTKmTFK
 /ucA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796285848; x=1796890648;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DuyYZhj0KGsqCFHx6Hox2q0zg6P468QWLEsbVH7LOKU=;
 b=vN8WAp/Lx1ichWvqm6yHOtYsQQBi4jgC/Ki+o5VdBN+0cvo+cbVklwOxeITEy1TNHh
 TOzQQ/wAdOFhBL4QBCkw2YOcEl8viLcYx54kmI28isi/hfY1xokwZPIE6dPkRZ4aSu6i
 F8nqd0wXnnw0kWa3LksVHvbX76CrA+cryw1TPiMCWlTGfRX1e79Mm6IWxIoV0KEvuGdT
 pV+Y8ke767KOoubGDkf3i28s285ZQ9LNb2UGnqnz1lAQ76/2YmzkXlWb2QQXMXNvclAM
 11VTUfDjXdfWKrTpOP6k8nffDE4H0ltvur1gVm5Mf8uochMzpDlibNnvFDEpSs+h2geA
 k0wg==
X-Forwarded-Encrypted: i=1;
 AL+hErG0NRNKhTQ17enakfRTxmG6LNEC+jkIIhBO/aR5cS19reZmoe7Lf7V05BW+D8tP84C63kx9gVo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/jAbMR34vic/XuC1GRDBLzgkptw/ldYJWBljhEGr7MuJvO7N+7
 oJ1VTwDeRAkrXcAV9VfsO2Cd8ChqZoLo6G+C4kGz1F0wG1jaQJl83RBMN8J2ZitJA0M=
X-Gm-Gg: AZFdTZdCqjjvHDZAAfDGyrUglE/mE4m1dVDJ/ROrSudIEFhhs+/89K9KdpXKQqGjr7w
 ZkuuPblfhhW0e0Ils7buGvTlZdOJ72CaCoBnEAUZ1PilP4bmw3WcVnc61oqf4B4pN20xfSGegkk
 FQowrurjcJeBaoEfcGCjkw3PFJyOQN0hdBwvZ/GiSLRaOCnG6/VHKaNf+VORqRjIdfeiGt5OdTh
 YUKUVH8QRr3kK+o+dTVGB6OAXAVCaECM9RLP+TU0qZsIcg8HBE9+D+4RHXwPkV+5XrUinZpYLS0
 z5GIV+Fv9OWkdreRuwUkQ6kCJOc0hTM+ICKwouHG5Rn3iwlKoFjbz4dqwm67LHn/sDuU/uzvRH5
 KsXmerDVToVXRzrRAJ0cAjrVZySxEAEdhn83Z9s4T1mTPctO4fy9di2Gs8fW83rUTaPlNIpubkY
 3jp2txWU8iDHwhIM42JfKyUJi+MNgyItLTH3C9IzgRsQgG3Zz5fiKe/CUmtTfFefIZ3hG71Z7k4
 oaUubss3mSOQdcgb3gXjjCXvzB+7pLrlnkP39WVEWfJyBd46V3MTt4uYBqE6Vc+/4ZlfVauknQ7
 lKZyAfKpT07ItQiVg2HY637q3uDZpaIj8Vfy1vBsVysJVgFNY8A+NZ2oqwv1JUFqFRJNfef6d4i
 d3oJhZY8K
X-Received: by 2002:a05:6000:310c:b0:487:27f9:844 with SMTP id
 ffacd0b85a97d-4abb627ed47mr100227363f8f.57.1796285848274; 
 Thu, 03 Dec 2026 00:17:28 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe75sm95041078f8f.24.2026.12.03.00.17.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:17:27 -0800 (PST)
Message-ID: <02965ed2-1c90-4f99-a1f2-1159f15f6f65@linaro.org>
Date: Thu, 3 Dec 2026 09:17:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 3/5] ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ)
 driver
To: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>,
 u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>, =?UTF-8?Q?=C5=81ukasz_Majewski?=
 <lukma@nabladev.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
 <20261202-ufs-mcq-v3-3-b24e163aa980@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261202-ufs-mcq-v3-3-b24e163aa980@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 14:27, Bhaskar Valaboju wrote:
> Add ufshcd-mcq.c/.h implementing the generic MCQ submit/poll/complete
> path: ring allocation (ufshcd_mcq_alloc), programming the queue-0
> SQ/CQ config and enabling it (ufshcd_mcq_make_operational), submitting
> a command and polling the hardware tail/head pointers for completion
> (ufshcd_mcq_send_command), and reading back the OCS of the completed
> entry (ufshcd_mcq_get_tr_ocs).
> 
> Like the SDB path, the completion poll watches the interrupt status
> for UFSHCD_ERROR_MASK and fails the command at once on a fatal error.
> After a timeout or such an error the command's CQ slot is left
> unconsumed, so a late completion would be matched to the next
> command. Instead of risking that, stop SQ fetching and fail every
> later command with -EIO. The OCS is reset to
> OCS_INVALID_COMMAND_STATUS before each submission, so a command that
> did not complete never reports the previous command's status.
> 
> Add the SQATTR/CQATTR/MCQCAP register fields this driver programs, and
> export ufshcd_cache_flush()/ufshcd_cache_invalidate() so this driver
> can reuse the existing cache-maintenance logic for its own SQ/CQ rings
> instead of duplicating it.
> 
> The driver is built only with the new CONFIG_UFS_MCQ option; without
> it, ufshcd-mcq.h provides stubs and the core keeps using SDB.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> ---
>   drivers/ufs/Kconfig      |  10 +++
>   drivers/ufs/Makefile     |   1 +
>   drivers/ufs/ufs-uclass.c |   4 +-
>   drivers/ufs/ufs.h        |   2 +
>   drivers/ufs/ufshcd-mcq.c | 210 +++++++++++++++++++++++++++++++++++++++++++++++
>   drivers/ufs/ufshcd-mcq.h |  52 ++++++++++++
>   drivers/ufs/ufshci.h     |   7 ++
>   7 files changed, 284 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
> index f174ca0841d..c7aa1b9984c 100644
> --- a/drivers/ufs/Kconfig
> +++ b/drivers/ufs/Kconfig
> @@ -8,6 +8,16 @@ config UFS
>   	  This selects support for Universal Flash Subsystem (UFS).
>   	  Say Y here if you want UFS Support.
>   
> +config UFS_MCQ
> +	bool "UFSHCI 4.0 Multi-Circular Queue (MCQ) support"
> +	depends on UFS
> +	help
> +	  This enables the UFSHCI 4.0 Multi-Circular Queue (MCQ) transfer
> +	  request path, as Linux does by default. It is only used on a
> +	  controller that advertises MCQ support and whose vendor glue
> +	  can locate the MCQ register banks; all other controllers keep
> +	  using the legacy Single Doorbell (SDB) path.
> +
>   config UFS_AMD_VERSAL2
>   	bool "AMD Versal Gen 2 UFS controller platform driver"
>   	depends on UFS && ARCH_VERSAL2
> diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
> index d60440ca119..d78798a1c2f 100644
> --- a/drivers/ufs/Makefile
> +++ b/drivers/ufs/Makefile
> @@ -4,6 +4,7 @@
>   #
>   
>   obj-$(CONFIG_UFS) += ufs-uclass.o
> +obj-$(CONFIG_UFS_MCQ) += ufshcd-mcq.o
>   obj-$(CONFIG_UFS_AMD_VERSAL2) += ufs-amd-versal2.o ufshcd-dwc.o
>   obj-$(CONFIG_UFS_CADENCE) += cdns-platform.o
>   obj-$(CONFIG_UFS_MEDIATEK) += ufs-mediatek.o
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index 1fb1b4bfae2..b922012b740 100644
> --- a/drivers/ufs/ufs-uclass.c
> +++ b/drivers/ufs/ufs-uclass.c
> @@ -757,7 +757,7 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
>    *
>    * Flush cache in aligned address..address+size range.
>    */
> -static void ufshcd_cache_flush(void *addr, unsigned long size)
> +void ufshcd_cache_flush(void *addr, unsigned long size)
>   {
>   	uintptr_t start_addr = (uintptr_t)addr & ~(ARCH_DMA_MINALIGN - 1);
>   	uintptr_t end_addr = ALIGN((uintptr_t)addr + size, ARCH_DMA_MINALIGN);
> @@ -770,7 +770,7 @@ static void ufshcd_cache_flush(void *addr, unsigned long size)
>    *
>    * Invalidate cache in aligned address..address+size range.
>    */
> -static void ufshcd_cache_invalidate(void *addr, unsigned long size)
> +void ufshcd_cache_invalidate(void *addr, unsigned long size)
>   {
>   	uintptr_t start_addr = (uintptr_t)addr & ~(ARCH_DMA_MINALIGN - 1);
>   	uintptr_t end_addr = ALIGN((uintptr_t)addr + size, ARCH_DMA_MINALIGN);
> diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
> index 8f95b88ccdf..0be25506511 100644
> --- a/drivers/ufs/ufs.h
> +++ b/drivers/ufs/ufs.h
> @@ -848,6 +848,8 @@ static inline void ufshcd_rmwl(struct ufs_hba *hba, u32 mask, u32 val, u32 reg)
>   }
>   
>   int ufshcd_probe(struct udevice *dev, struct ufs_hba_ops *hba_ops);
> +void ufshcd_cache_flush(void *addr, unsigned long size);
> +void ufshcd_cache_invalidate(void *addr, unsigned long size);
>   
>   int ufshcd_read_desc_param(struct ufs_hba *hba, enum desc_idn desc_id,
>   			   int desc_index, u8 param_offset, u8 *param_read_buf,
> diff --git a/drivers/ufs/ufshcd-mcq.c b/drivers/ufs/ufshcd-mcq.c
> new file mode 100644
> index 00000000000..8af830769ab
> --- /dev/null
> +++ b/drivers/ufs/ufshcd-mcq.c
> @@ -0,0 +1,210 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * ufshcd-mcq.c - UFSHCI 4.0 Multi-Circular Queue (MCQ) support
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + *
> + * Allocates a single SQ/CQ pair (queue index 0) and drives it with a
> + * strict submit-then-poll sequence: at most one command is ever
> + * outstanding, so there is no need to track multiple in-flight
> + * requests or use interrupts - the hardware tail/head pointers are
> + * polled directly, the same way the legacy SDB path does.
> + */
> +
> +#include <dm.h>
> +#include <log.h>
> +#include <malloc.h>
> +#include <memalign.h>
> +#include <phys2bus.h>
> +#include <time.h>
> +#include <dm/device_compat.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/iopoll.h>
> +
> +#include "ufs.h"
> +#include "ufshcd-mcq.h"
> +
> +/*
> + * Submission/completion poll timeout, ms. Unlike the SDB path, this
> + * applies in every power mode, including SLOWAUTO during early init:
> + * a command that never completes must not hang the boot.
> + */
> +#define MCQ_POLL_TIMEOUT_MS	1500
> +
> +/* SQ stop poll timeout, us */
> +#define MCQ_SQ_STOP_TIMEOUT_US	100000
> +
> +bool ufshcd_mcq_capable(struct ufs_hba *hba)
> +{
> +	return (hba->capabilities & MASK_MCQ_SUPPORT) &&
> +	       hba->ops && hba->ops->mcq_config_resource;
> +}
> +
> +int ufshcd_mcq_alloc(struct ufs_hba *hba)
> +{
> +	hba->mcq_depth = UFSHCD_MCQ_DEPTH;
> +
> +	hba->mcq_sqe_base = memalign(1024,
> +				     ALIGN(sizeof(struct utp_transfer_req_desc) * hba->mcq_depth,
> +					   ARCH_DMA_MINALIGN));
> +	if (!hba->mcq_sqe_base) {
> +		dev_err(hba->dev, "MCQ SQ ring allocation failed\n");
> +		return -ENOMEM;
> +	}
> +
> +	hba->mcq_cqe_base = memalign(1024,
> +				     ALIGN(sizeof(struct cq_entry) * hba->mcq_depth,
> +					   ARCH_DMA_MINALIGN));
> +	if (!hba->mcq_cqe_base) {
> +		dev_err(hba->dev, "MCQ CQ ring allocation failed\n");
> +		free(hba->mcq_sqe_base);
> +		hba->mcq_sqe_base = NULL;
> +		return -ENOMEM;
> +	}
> +
> +	memset(hba->mcq_sqe_base, 0,
> +	       sizeof(struct utp_transfer_req_desc) * hba->mcq_depth);
> +	memset(hba->mcq_cqe_base, 0,
> +	       sizeof(struct cq_entry) * hba->mcq_depth);
> +	ufshcd_cache_flush(hba->mcq_sqe_base,
> +			   sizeof(struct utp_transfer_req_desc) * hba->mcq_depth);
> +	ufshcd_cache_flush(hba->mcq_cqe_base,
> +			   sizeof(struct cq_entry) * hba->mcq_depth);
> +
> +	return 0;
> +}
> +
> +int ufshcd_mcq_make_operational(struct ufs_hba *hba)
> +{
> +	dma_addr_t sqe_dma_addr, cqe_dma_addr;
> +	u32 qsize;
> +
> +	sqe_dma_addr = dev_phys_to_bus(hba->dev,
> +				       (phys_addr_t)(uintptr_t)hba->mcq_sqe_base);
> +	cqe_dma_addr = dev_phys_to_bus(hba->dev,
> +				       (phys_addr_t)(uintptr_t)hba->mcq_cqe_base);
> +
> +	qsize = hba->mcq_depth * MCQ_ENTRY_SIZE_IN_DWORD - 1;
> +
> +	/* Submission Queue base address + doorbell/interrupt-status offsets */
> +	writel(lower_32_bits(sqe_dma_addr), hba->mcq_cfg_base + REG_SQLBA);
> +	writel(upper_32_bits(sqe_dma_addr), hba->mcq_cfg_base + REG_SQUBA);
> +	writel((u32)((u8 *)hba->mcq_sqd_base - (u8 *)hba->mmio_base),
> +	       hba->mcq_cfg_base + REG_SQDAO);
> +	writel((u32)((u8 *)hba->mcq_sqis_base - (u8 *)hba->mmio_base),
> +	       hba->mcq_cfg_base + REG_SQISAO);
> +
> +	/* Completion Queue base address + doorbell/interrupt-status offsets */
> +	writel(lower_32_bits(cqe_dma_addr), hba->mcq_cfg_base + REG_CQLBA);
> +	writel(upper_32_bits(cqe_dma_addr), hba->mcq_cfg_base + REG_CQUBA);
> +	writel((u32)((u8 *)hba->mcq_cqd_base - (u8 *)hba->mmio_base),
> +	       hba->mcq_cfg_base + REG_CQDAO);
> +	writel((u32)((u8 *)hba->mcq_cqis_base - (u8 *)hba->mmio_base),
> +	       hba->mcq_cfg_base + REG_CQISAO);
> +
> +	hba->mcq_sq_tail_slot = 0;
> +	hba->mcq_cq_head_slot = 0;
> +	hba->mcq_failed = false;
> +
> +	/* Enable Completion Queue, then Submission Queue (queue id 0) */
> +	writel(MCQ_QUEUE_ENABLE | qsize, hba->mcq_cfg_base + REG_CQATTR);
> +	writel(MCQ_QUEUE_ENABLE | qsize, hba->mcq_cfg_base + REG_SQATTR);
> +
> +	/* Throttle max active commands to the depth we actually allocated */
> +	ufshcd_rmwl(hba, MCQ_CFG_MAC_MASK,
> +		    FIELD_PREP(MCQ_CFG_MAC_MASK, hba->mcq_depth - 1),
> +		    REG_UFS_MCQ_CFG);
> +
> +	/* Switch the controller's data-command path over to MCQ */
> +	ufshcd_rmwl(hba, MCQ_MODE_SELECT, MCQ_MODE_SELECT, REG_UFS_MEM_CFG);
> +
> +	dev_dbg(hba->dev, "MCQ operational, depth=%u\n", hba->mcq_depth);
> +
> +	return 0;
> +}
> +
> +/*
> + * A command did not complete: its SQ entry has been consumed but its CQ
> + * slot has not, so a late completion would be taken for the next
> + * command's. Stop SQ fetching and refuse all further commands rather
> + * than risk matching a command to the wrong completion.
> + */
> +static void ufshcd_mcq_fail(struct ufs_hba *hba)
> +{
> +	u32 val;
> +
> +	writel(SQ_STOP, hba->mcq_sqd_base + REG_SQRTC);
> +	if (readl_poll_timeout(hba->mcq_sqd_base + REG_SQRTS, val,
> +			       val & SQ_STS, MCQ_SQ_STOP_TIMEOUT_US))
> +		dev_err(hba->dev, "MCQ: SQ stop timed out\n");
> +
> +	hba->mcq_failed = true;
> +	dev_err(hba->dev, "MCQ: queue disabled, further commands will fail\n");
> +}
> +
> +int ufshcd_mcq_send_command(struct ufs_hba *hba)
> +{
> +	struct utp_transfer_req_desc *sqe;
> +	unsigned long start;
> +	u32 cq_tail_slot;
> +	u32 intr_status;
> +
> +	if (hba->mcq_failed)
> +		return -EIO;
> +
> +	/* Never report a previous command's status for this one */
> +	hba->mcq_last_ocs = OCS_INVALID_COMMAND_STATUS;
> +
> +	sqe = &hba->mcq_sqe_base[hba->mcq_sq_tail_slot];
> +	memcpy(sqe, hba->utrdl, sizeof(*sqe));
> +	ufshcd_cache_flush(sqe, sizeof(*sqe));
> +
> +	hba->mcq_sq_tail_slot++;
> +	if (hba->mcq_sq_tail_slot == hba->mcq_depth)
> +		hba->mcq_sq_tail_slot = 0;
> +
> +	/* Make sure the SQE write lands before the controller is told to fetch it */
> +	wmb();
> +	writel(hba->mcq_sq_tail_slot * sizeof(struct utp_transfer_req_desc),
> +	       hba->mcq_sqd_base + REG_SQTP);
> +
> +	start = get_timer(0);
> +	do {
> +		intr_status = ufshcd_readl(hba, REG_INTERRUPT_STATUS);
> +		ufshcd_writel(hba, intr_status, REG_INTERRUPT_STATUS);
> +
> +		if (intr_status & hba->intr_mask & UFSHCD_ERROR_MASK) {
> +			dev_err(hba->dev, "MCQ: error in status:%08x\n",
> +				intr_status);
> +			ufshcd_mcq_fail(hba);
> +			return -EIO;
> +		}
> +
> +		if (get_timer(start) > MCQ_POLL_TIMEOUT_MS) {
> +			dev_err(hba->dev, "MCQ: timed out waiting for completion\n");
> +			ufshcd_mcq_fail(hba);
> +			return -ETIMEDOUT;
> +		}
> +
> +		cq_tail_slot = readl(hba->mcq_cqd_base + REG_CQTP) /
> +				sizeof(struct cq_entry);
> +	} while (cq_tail_slot == hba->mcq_cq_head_slot);
> +
> +	ufshcd_cache_invalidate(&hba->mcq_cqe_base[hba->mcq_cq_head_slot],
> +				sizeof(struct cq_entry));
> +	hba->mcq_last_ocs = hba->mcq_cqe_base[hba->mcq_cq_head_slot].overall_status;
> +
> +	hba->mcq_cq_head_slot++;
> +	if (hba->mcq_cq_head_slot == hba->mcq_depth)
> +		hba->mcq_cq_head_slot = 0;
> +	writel(hba->mcq_cq_head_slot * sizeof(struct cq_entry),
> +	       hba->mcq_cqd_base + REG_CQHP);
> +
> +	return 0;
> +}
> +
> +int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba)
> +{
> +	return hba->mcq_last_ocs & MASK_OCS;
> +}
> diff --git a/drivers/ufs/ufshcd-mcq.h b/drivers/ufs/ufshcd-mcq.h
> new file mode 100644
> index 00000000000..1525a21d6c9
> --- /dev/null
> +++ b/drivers/ufs/ufshcd-mcq.h
> @@ -0,0 +1,52 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * ufshcd-mcq.h - UFSHCI 4.0 Multi-Circular Queue (MCQ) support
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#ifndef __UFSHCD_MCQ_H
> +#define __UFSHCD_MCQ_H
> +
> +#include <linux/errno.h>
> +#include <linux/types.h>
> +
> +struct ufs_hba;
> +
> +/* Minimum ring depth needed to let the SQ/CQ pointers advance */
> +#define UFSHCD_MCQ_DEPTH	2
> +
> +#if IS_ENABLED(CONFIG_UFS_MCQ)
> +bool ufshcd_mcq_capable(struct ufs_hba *hba);
> +int ufshcd_mcq_alloc(struct ufs_hba *hba);
> +int ufshcd_mcq_make_operational(struct ufs_hba *hba);
> +int ufshcd_mcq_send_command(struct ufs_hba *hba);
> +int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba);
> +#else
> +static inline bool ufshcd_mcq_capable(struct ufs_hba *hba)
> +{
> +	return false;
> +}
> +
> +static inline int ufshcd_mcq_alloc(struct ufs_hba *hba)
> +{
> +	return -ENOSYS;
> +}
> +
> +static inline int ufshcd_mcq_make_operational(struct ufs_hba *hba)
> +{
> +	return -ENOSYS;
> +}
> +
> +static inline int ufshcd_mcq_send_command(struct ufs_hba *hba)
> +{
> +	return -ENOSYS;
> +}
> +
> +static inline int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba)
> +{
> +	return -ENOSYS;
> +}
> +#endif
> +
> +#endif /* __UFSHCD_MCQ_H */
> diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
> index e06911f292f..6453464b043 100644
> --- a/drivers/ufs/ufshci.h
> +++ b/drivers/ufs/ufshci.h
> @@ -119,6 +119,13 @@ enum {
>   };
>   
>   #define SQ_ICU_ERR_CODE_MASK		GENMASK(7, 4)
> +
> +/* SQATTR/CQATTR bit fields */
> +#define MCQ_QUEUE_ENABLE	BIT(31)
> +#define MCQ_ENTRY_SIZE_IN_DWORD	8
> +
> +/* REG_UFS_MCQ_CFG - MCQ global config 380h */
> +#define MCQ_CFG_MAC_MASK	GENMASK(16, 8)
>   #define UFS_MASK(mask, offset)		((mask) << (offset))
>   
>   /* UFS Version 08h */
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
